import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/categoria.dart';

class CategoriasService {
  final ApiClient _client;

  CategoriasService(this._client);

  Future<List<Categoria>> listar() async {
    try {
      final response = await _client.dio.get('/categorias');
      final list = response.data as List<dynamic>;
      return list
          .map((e) => Categoria.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<Categoria> crear({required String nombre, String? descripcion}) async {
    try {
      final response = await _client.dio.post(
        '/categorias',
        data: {
          'nombre': nombre,
          if (descripcion != null && descripcion.isNotEmpty)
            'descripcion': descripcion,
        },
      );
      return Categoria.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<Categoria> actualizar(
    int id, {
    required String nombre,
    String? descripcion,
  }) async {
    try {
      final response = await _client.dio.patch(
        '/categorias/$id',
        data: {
          'nombre': nombre,
          if (descripcion != null) 'descripcion': descripcion,
        },
      );
      return Categoria.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<void> eliminar(int id) async {
    try {
      await _client.dio.delete('/categorias/$id');
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }
}
