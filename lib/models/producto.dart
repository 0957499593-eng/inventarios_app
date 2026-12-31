class Producto {
  final int id;
  final String sku;
  final String nombre;
  final String? descripcion;
  final double precio;
  final int stockActual;
  final int stockMinimo;
  final bool activo;
  final int categoriaId;
  final String categoriaNombre;

  const Producto({
    required this.id,
    required this.sku,
    required this.nombre,
    this.descripcion,
    required this.precio,
    required this.stockActual,
    required this.stockMinimo,
    this.activo = true,
    required this.categoriaId,
    this.categoriaNombre = '',
  });

  bool get tieneBajoStock => stockActual <= stockMinimo;

  factory Producto.fromJson(Map<String, dynamic> json) {
    final rawPrecio = json['precio'];
    final precioParsed = rawPrecio is num
        ? rawPrecio.toDouble()
        : double.tryParse(rawPrecio.toString()) ?? 0.0;

    final catMap = json['categoria'] as Map<String, dynamic>?;

    return Producto(
      id: json['id'] as int,
      sku: json['sku'] as String,
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String?,
      precio: precioParsed,
      stockActual: (json['stockActual'] as num).toInt(),
      stockMinimo: (json['stockMinimo'] as num).toInt(),
      activo: (json['activo'] as bool?) ?? true,
      categoriaId: (json['categoriaId'] as num).toInt(),
      categoriaNombre: (catMap?['nombre'] as String?) ?? 'Sin categoría',
    );
  }
}
