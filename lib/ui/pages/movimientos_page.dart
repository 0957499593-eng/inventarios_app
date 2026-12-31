import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/inventario_provider.dart';
import '../ui.dart';
class MovimientosPage extends StatefulWidget {
const MovimientosPage({super.key});
@override
State<MovimientosPage> createState() => _MovimientosPageState();
}
class _MovimientosPageState extends State<MovimientosPage> {
@override
void initState() {
super.initState();
WidgetsBinding.instance.addPostFrameCallback((_) {
final inv = context.read<InventarioProvider>();
if (inv.productos.isEmpty) inv.cargarProductos();
inv.cargarMovimientos();
});
}
Future<void> _mostrarDialogoNuevoMovimiento() async {
final inv = context.read<InventarioProvider>();
if (inv.productos.isEmpty) {
ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(content: Text('No hay productos registrados todavía')),
);
return;
}
final formKey = GlobalKey<FormState>();
int productoId = inv.productos.first.id;
String tipo = 'ENTRADA';
final cantidadCtrl = TextEditingController(text: '1');
final motivoCtrl = TextEditingController();
await showDialog<void>(
context: context,
builder: (ctx) => StatefulBuilder(
builder: (ctx, setDialogState) => AlertDialog(
title: const Text('Registrar Movimiento'),
content: SingleChildScrollView(
child: Form(
key: formKey,
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
DropdownButtonFormField<int>(
initialValue: productoId,
isExpanded: true,
decoration: const InputDecoration(labelText: 'Producto'),
items: inv.productos
.map(
(p) => DropdownMenuItem(
value: p.id,
child: Text('${p.sku} - ${p.nombre} (Stock: ${p.stockActual})'),
),
)
.toList(),
onChanged: (val) {
if (val != null) {
setDialogState(() => productoId = val);
}
},
),
const SizedBox(height: 12),
SegmentedButton<String>(
segments: const [
ButtonSegment(
value: 'ENTRADA',
label: Text('Entrada'),
icon: Icon(Icons.arrow_downward_rounded),
),
ButtonSegment(
value: 'SALIDA',
label: Text('Salida'),
icon: Icon(Icons.arrow_upward_rounded),
),
],
selected: {tipo},
onSelectionChanged: (s) {
setDialogState(() => tipo = s.first);
},
),
const SizedBox(height: 12),
AppTextField(
controller: cantidadCtrl,
label: 'Cantidad',
keyboardType: TextInputType.number,
validator: (v) {
final n = int.tryParse(v ?? '');
if (n == null || n <= 0) return 'Cantidad debe ser > 0';
return null;
},
),
const SizedBox(height: 10),
AppTextField(
controller: motivoCtrl,
label: 'Motivo (opcional)',
),
],
),
),
),
actions: [
TextButton(
onPressed: () => Navigator.pop(ctx),
child: const Text('Cancelar'),
),
FilledButton(
onPressed: () async {
if (!formKey.currentState!.validate()) return;
final prod = inv.productos.firstWhere((p) => p.id == productoId);
                final cant = int.parse(cantidadCtrl.text.trim());
                final esEnt = tipo == 'ENTRADA';
                final ok = await showDialog<bool>(
                  context: ctx,
                  builder: (cCtx) => AlertDialog(
                    title: Text(esEnt ? '¿Registrar la entrada?' : '¿Registrar la salida?'),
                    content: Text(esEnt
                        ? 'Se sumarán $cant uds a "${prod.nombre}". Los movimientos no se pueden editar ni eliminar.'
                        : 'Se descontarán $cant uds de "${prod.nombre}". Los movimientos no se pueden editar ni eliminar.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(cCtx, false), child: const Text('Cancelar')),
                      FilledButton(onPressed: () => Navigator.pop(cCtx, true), child: const Text('Registrar')),
                    ],
                  ),
                );
                if (ok != true) return;
final err = await inv.registrarMovimiento(
productoId: productoId,
tipo: tipo,
cantidad: int.parse(cantidadCtrl.text.trim()),
motivo: motivoCtrl.text.trim(),
);
if (ctx.mounted) {
Navigator.pop(ctx);
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(err ?? 'Movimiento registrado'),
),
);
}
},
child: const Text('Guardar'),
),
],
),
),
);
}
@override
Widget build(BuildContext context) {
final inv = context.watch<InventarioProvider>();
return MainScaffoldTemplate(
title: 'Movimientos de Stock',
currentIndex: 2,
onDestinationSelected: (i) {
        if (i == 3) { context.go('/perfil'); return; }
if (i == 0) context.go('/productos');
if (i == 1) context.go('/categorias');
},
floatingActionButton: FloatingActionButton.extended(
onPressed: _mostrarDialogoNuevoMovimiento,
icon: const Icon(Icons.swap_vert_rounded),
label: const Text('Movimiento'),
),
body: RefreshIndicator(
onRefresh: inv.cargarMovimientos,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
SegmentedButton<String?>(
segments: const [
ButtonSegment(value: null, label: Text('Todos')),
ButtonSegment(value: 'ENTRADA', label: Text('Entradas')),
ButtonSegment(value: 'SALIDA', label: Text('Salidas')),
],
selected: {inv.tipoMovimientoFiltro},
onSelectionChanged: (s) => inv.setTipoMovimientoFiltro(s.first),
),
const SizedBox(height: 12),
if (inv.loadingMovimientos)
const Padding(
padding: EdgeInsets.all(32),
child: AppLoader(message: 'Cargando historial...'),
)
else if (inv.movimientos.isEmpty)
EmptyStateMolecule(
icon: Icons.swap_vert_rounded,
title: 'Sin movimientos registrados',
subtitle: 'Registra entradas o salidas para llevar trazabilidad.',
actionLabel: 'Registrar movimiento',
onAction: _mostrarDialogoNuevoMovimiento,
)
else
...inv.movimientos.map(
(m) {
final f =
'${m.creadoEn.day.toString().padLeft(2, '0')}/${m.creadoEn.month.toString().padLeft(2, '0')}/${m.creadoEn.year}';
return MovimientoTileOrganism(
productoNombre: m.productoNombre,
sku: m.productoSku,
tipo: m.tipo,
cantidad: m.cantidad,
motivo: m.motivo,
fecha: f,
usuarioNombre: m.usuarioNombre,
);
},
),
],
),
),
);
}
}
