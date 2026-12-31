import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/producto.dart';

class ProductosService {
  final ApiClient _client;

  ProductosService(this._client);

  Future<List<Producto>> listar({
    String? buscar,
    int? categoriaId,
    bool bajoStock = false,
  }) async {
    try {
      final response = await _client.dio.get(
        '/productos',
        queryParameters: {
          'page': 1,
          'limit': 100,
          if (buscar != null && buscar.trim().isNotEmpty)
            'buscar': buscar.trim(),
          if (categoriaId != null) 'categoriaId': categoriaId,
          if (bajoStock) 'bajoStock': true,
        },
      );
      final body = response.data as Map<String, dynamic>;
      final list = body['data'] as List<dynamic>;
      return list
          .map((e) => Producto.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<Producto> crear({
    required String sku,
    required String nombre,
    String? descripcion,
    required double precio,
    int stockInicial = 0,
    int stockMinimo = 5,
    required int categoriaId,
  }) async {
    try {
      final response = await _client.dio.post(
        '/productos',
        data: {
          'sku': sku,
          'nombre': nombre,
          if (descripcion != null && descripcion.isNotEmpty)
            'descripcion': descripcion,
          'precio': precio,
          'stockInicial': stockInicial,
          'stockMinimo': stockMinimo,
          'categoriaId': categoriaId,
        },
      );
      return Producto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<Producto> actualizar(
    int id, {
    required String sku,
    required String nombre,
    String? descripcion,
    required double precio,
    required int stockMinimo,
    required int categoriaId,
  }) async {
    try {
      final response = await _client.dio.patch(
        '/productos/$id',
        data: {
          'sku': sku,
          'nombre': nombre,
          if (descripcion != null) 'descripcion': descripcion,
          'precio': precio,
          'stockMinimo': stockMinimo,
          'categoriaId': categoriaId,
        },
      );
      return Producto.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<void> eliminar(int id) async {
    try {
      await _client.dio.delete('/productos/$id');
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }
}
