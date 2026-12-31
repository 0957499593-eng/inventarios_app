class Movimiento {
  final int id;
  final String tipo;
  final int cantidad;
  final String? motivo;
  final DateTime creadoEn;
  final int productoId;
  final String productoNombre;
  final String productoSku;
  final String? usuarioNombre;

  const Movimiento({
    required this.id,
    required this.tipo,
    required this.cantidad,
    this.motivo,
    required this.creadoEn,
    required this.productoId,
    required this.productoNombre,
    required this.productoSku,
    this.usuarioNombre,
  });

  factory Movimiento.fromJson(Map<String, dynamic> json) {
    final prodMap = json['producto'] as Map<String, dynamic>?;
    final userMap = json['usuario'] as Map<String, dynamic>?;

    return Movimiento(
      id: json['id'] as int,
      tipo: json['tipo'] as String,
      cantidad: (json['cantidad'] as num).toInt(),
      motivo: json['motivo'] as String?,
      creadoEn: DateTime.tryParse(json['creadoEn']?.toString() ?? '') ??
          DateTime.now(),
      productoId: (json['productoId'] as num).toInt(),
      productoNombre: (prodMap?['nombre'] as String?) ?? 'Producto',
      productoSku: (prodMap?['sku'] as String?) ?? '',
      usuarioNombre: userMap?['nombre'] as String?,
    );
  }
}
