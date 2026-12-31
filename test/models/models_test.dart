import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/models/categoria.dart';
import 'package:inventarios_app/models/movimiento.dart';
import 'package:inventarios_app/models/producto.dart';
import 'package:inventarios_app/models/usuario.dart';

void main() {
  group('Modelos de dominio', () {
    test('Usuario identifica correctamente roles ADMIN y BODEGUERO', () {
      final admin = Usuario.fromJson({
        'id': 1,
        'email': 'admin@inventarios.com',
        'nombre': 'Admin',
        'rol': 'ADMIN',
      });
      final bodeguero = Usuario.fromJson({
        'id': 2,
        'email': 'bod@inventarios.com',
        'nombre': 'Bodeguero',
        'rol': 'BODEGUERO',
      });

      expect(admin.isAdmin, isTrue);
      expect(admin.isBodeguero, isFalse);
      expect(bodeguero.isBodeguero, isTrue);
    });

    test('Producto parsea precio String/num y detecta bajoStock', () {
      final p = Producto.fromJson({
        'id': 10,
        'sku': 'SKU-10',
        'nombre': 'Mouse Óptico',
        'precio': '19.99',
        'stockActual': 3,
        'stockMinimo': 5,
        'categoriaId': 1,
        'categoria': {'id': 1, 'nombre': 'Periféricos'},
      });

      expect(p.precio, 19.99);
      expect(p.tieneBajoStock, isTrue);
      expect(p.categoriaNombre, 'Periféricos');
    });

    test('Categoria y Movimiento deserializan correctamente', () {
      final cat = Categoria.fromJson({
        'id': 1,
        'nombre': 'Electrónica',
        'descripcion': 'Equipos',
      });
      final mov = Movimiento.fromJson({
        'id': 5,
        'tipo': 'ENTRADA',
        'cantidad': 12,
        'motivo': 'Compra',
        'creadoEn': '2026-12-30T10:00:00.000Z',
        'productoId': 10,
        'producto': {'nombre': 'Mouse Óptico', 'sku': 'SKU-10'},
        'usuario': {'nombre': 'Admin'},
      });

      expect(cat.nombre, 'Electrónica');
      expect(mov.tipo, 'ENTRADA');
      expect(mov.cantidad, 12);
      expect(mov.usuarioNombre, 'Admin');
    });
  });
}
