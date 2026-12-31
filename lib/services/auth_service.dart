import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/usuario.dart';

class AuthService {
  final ApiClient _client;

  AuthService(this._client);

  Future<({String token, Usuario usuario})> login(
    String email,
    String password,
  ) async {
    try {
      final response = await _client.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );
      final data = response.data as Map<String, dynamic>;
      final token = data['accessToken'] as String;
      final usuario = Usuario.fromJson(data['usuario'] as Map<String, dynamic>);
      await _client.saveToken(token);
      return (token: token, usuario: usuario);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<({String token, Usuario usuario})> register({
    required String nombre,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _client.dio.post(
        '/auth/register',
        data: {'nombre': nombre, 'email': email, 'password': password},
      );
      final data = response.data as Map<String, dynamic>;
      final token = data['accessToken'] as String;
      final usuario = Usuario.fromJson(data['usuario'] as Map<String, dynamic>);
      await _client.saveToken(token);
      return (token: token, usuario: usuario);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<Usuario> me() async {
    try {
      final response = await _client.dio.get('/auth/me');
      return Usuario.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<void> logout() => _client.clearToken();
}
