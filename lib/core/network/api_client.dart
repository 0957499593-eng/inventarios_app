import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../config/api_config.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiClient {
  static const String tokenKey = 'auth_token';
  final Dio dio;
  final FlutterSecureStorage storage;

  ApiClient({FlutterSecureStorage? storage})
      : storage = storage ?? const FlutterSecureStorage(),
        dio = Dio(
          BaseOptions(
            baseUrl: ApiConfig.baseUrl,
            connectTimeout: ApiConfig.connectTimeout,
            receiveTimeout: ApiConfig.receiveTimeout,
            headers: {'Content-Type': 'application/json'},
          ),
        ) {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await this.storage.read(key: tokenKey);
          if (token != null && token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          handler.next(options);
        },
        onError: (DioException error, handler) {
          handler.next(error);
        },
      ),
    );
  }

  Future<void> saveToken(String token) =>
      storage.write(key: tokenKey, value: token);

  Future<String?> readToken() => storage.read(key: tokenKey);

  Future<void> clearToken() => storage.delete(key: tokenKey);

  static ApiException mapDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return ApiException(
        'El servidor está despertando o no hay conexión. Intenta nuevamente en unos segundos.',
      );
    }

    final status = e.response?.statusCode;
    final data = e.response?.data;
    String serverMessage = 'Error inesperado en el servidor';

    if (data is Map<String, dynamic> && data['message'] != null) {
      final rawMsg = data['message'];
      serverMessage = rawMsg is List ? rawMsg.join(', ') : rawMsg.toString();
    }

    return ApiException(serverMessage, statusCode: status);
  }
}
