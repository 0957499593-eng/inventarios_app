import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../ui.dart';
class PrototipoProductosPage extends StatelessWidget {
const PrototipoProductosPage({super.key});
@override
Widget build(BuildContext context) {
return MainScaffoldTemplate(
title: 'Inventario de Bodega',
currentIndex: 0,
onDestinationSelected: (i) {
if (i == 1) context.go('/categorias');
if (i == 2) context.go('/movimientos');
},
body: ListView(
padding: const EdgeInsets.all(16),
children: const [
Row(
children: [
Expanded(
child: StatCardMolecule(
title: 'Total Productos',
value: '24',
icon: Icons.inventory_2_rounded,
),
),
SizedBox(width: 10),
Expanded(
child: StatCardMolecule(
title: 'Bajo Stock',
value: '3',
icon: Icons.warning_amber_rounded,
color: Color(0xFFD97706),
),
),
],
),
SizedBox(height: 16),
ProductoCardOrganism(
sku: 'SKU-001',
nombre: 'Teclado Mecánico RGB',
categoriaNombre: 'Periféricos',
precio: 49.99,
stockActual: 15,
stockMinimo: 5,
canEdit: true,
),
ProductoCardOrganism(
sku: 'SKU-002',
nombre: 'Monitor 24" Full HD',
categoriaNombre: 'Monitores',
precio: 165.00,
stockActual: 2,
stockMinimo: 4,
canEdit: true,
),
],
),
);
}
}
class PrototipoCategoriasPage extends StatelessWidget {
const PrototipoCategoriasPage({super.key});
@override
Widget build(BuildContext context) {
return MainScaffoldTemplate(
title: 'Categorías',
currentIndex: 1,
onDestinationSelected: (i) {
if (i == 0) context.go('/productos');
if (i == 2) context.go('/movimientos');
},
body: ListView(
padding: const EdgeInsets.all(16),
children: const [
CategoriaCardOrganism(
nombre: 'Periféricos',
descripcion: 'Teclados, ratones y accesorios de escritorio',
canEdit: true,
),
CategoriaCardOrganism(
nombre: 'Monitores',
descripcion: 'Pantallas LED e IPS de oficina',
canEdit: true,
),
],
),
);
}
}
class PrototipoMovimientosPage extends StatelessWidget {
const PrototipoMovimientosPage({super.key});
@override
Widget build(BuildContext context) {
return MainScaffoldTemplate(
title: 'Movimientos de Stock',
currentIndex: 2,
onDestinationSelected: (i) {
if (i == 0) context.go('/productos');
if (i == 1) context.go('/categorias');
},
body: ListView(
padding: const EdgeInsets.all(16),
children: const [
MovimientoTileOrganism(
productoNombre: 'Teclado Mecánico RGB',
sku: 'SKU-001',
tipo: 'ENTRADA',
cantidad: 10,
motivo: 'Compra a proveedor #402',
fecha: '30/12/2026',
usuarioNombre: 'Administrador Principal',
),
MovimientoTileOrganism(
productoNombre: 'Monitor 24" Full HD',
sku: 'SKU-002',
tipo: 'SALIDA',
cantidad: 2,
motivo: 'Entrega departamento ventas',
fecha: '30/12/2026',
usuarioNombre: 'Carlos Bodeguero',
),
],
),
);
}
}
