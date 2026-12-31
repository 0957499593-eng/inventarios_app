import 'package:dio/dio.dart';
import '../core/network/api_client.dart';
import '../models/movimiento.dart';

class MovimientosService {
  final ApiClient _client;

  MovimientosService(this._client);

  Future<List<Movimiento>> listar({int? productoId, String? tipo}) async {
    try {
      final response = await _client.dio.get(
        '/movimientos',
        queryParameters: {
          'page': 1,
          'limit': 100,
          if (productoId != null) 'productoId': productoId,
          if (tipo != null && tipo.isNotEmpty) 'tipo': tipo,
        },
      );
      final body = response.data as Map<String, dynamic>;
      final list = body['data'] as List<dynamic>;
      return list
          .map((e) => Movimiento.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ApiClient.mapDioError(e);
    }
  }

  Future<Movimiento> registrar({
    required int productoId,
    required String tipo,
required int cantidad,
String? motivo,
}) async {
try {
final response = await _client.dio.post(
'/movimientos',
data: {
'productoId': productoId,
'tipo': tipo,
'cantidad': cantidad,
if (motivo != null && motivo.isNotEmpty) 'motivo': motivo,
},
);
return Movimiento.fromJson(response.data as Map<String, dynamic>);
} on DioException catch (e) {
throw ApiClient.mapDioError(e);
}
}
}
