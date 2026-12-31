import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/producto.dart';
import '../../providers/auth_provider.dart';
import '../../providers/inventario_provider.dart';
import '../ui.dart';

class ProductosPage extends StatefulWidget {
  const ProductosPage({super.key});

  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final inv = context.read<InventarioProvider>();
      if (inv.categorias.isEmpty) inv.cargarCategorias();
      if (inv.productos.isEmpty) inv.cargarProductos();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _mostrarDialogoProducto({Producto? producto}) async {
    final inv = context.read<InventarioProvider>();
    if (inv.categorias.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Crea primero al menos una categoría antes de agregar productos'),
        ),
      );
      return;
    }

    final formKey = GlobalKey<FormState>();
    final skuCtrl = TextEditingController(text: producto?.sku ?? '');
    final nombreCtrl = TextEditingController(text: producto?.nombre ?? '');
    final descCtrl = TextEditingController(text: producto?.descripcion ?? '');
    final precioCtrl = TextEditingController(
      text: producto != null ? producto.precio.toStringAsFixed(2) : '',
    );
    final stockIniCtrl = TextEditingController(text: '0');
    final stockMinCtrl = TextEditingController(
      text: (producto?.stockMinimo ?? 5).toString(),
    );
    int categoriaId = producto?.categoriaId ?? inv.categorias.first.id;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(producto == null ? 'Nuevo Producto' : 'Editar Producto'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppTextField(
                    controller: skuCtrl,
                    label: 'SKU',
                    hint: 'SKU-001',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                  ),
                  const SizedBox(height: 10),
                  AppTextField(
                    controller: nombreCtrl,
                    label: 'Nombre',
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
                  ),
                  const SizedBox(height: 10),
                  AppTextField(
                    controller: descCtrl,
                    label: 'Descripción (opcional)',
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<int>(
                    initialValue: categoriaId,
                    decoration: const InputDecoration(labelText: 'Categoría'),
                    items: inv.categorias
                        .map(
                          (c) => DropdownMenuItem(
                            value: c.id,
                            child: Text(c.nombre),
                          ),
                        )
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setDialogState(() => categoriaId = val);
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                  AppTextField(
                    controller: precioCtrl,
                    label: 'Precio (\$)',
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    validator: (v) {
                      final p = double.tryParse(v ?? '');
                      if (p == null || p <= 0) return 'Precio inválido';
                      return null;
                    },
                  ),
                  if (producto == null) ...[
                    const SizedBox(height: 10),
                    AppTextField(
                      controller: stockIniCtrl,
                      label: 'Stock inicial',
                      keyboardType: TextInputType.number,
                      validator: (v) {
                        final n = int.tryParse(v ?? '');
                        if (n == null || n < 0) return 'Debe ser >= 0';
                        return null;
                      },
                    ),
                  ],
                  const SizedBox(height: 10),
                  AppTextField(
                    controller: stockMinCtrl,
                    label: 'Stock mínimo alerta',
                    keyboardType: TextInputType.number,
                    validator: (v) {
                      final n = int.tryParse(v ?? '');
                      if (n == null || n < 0) return 'Debe ser >= 0';
                      return null;
                    },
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
                final okSave = await showDialog<bool>(
                  context: ctx,
                  builder: (cCtx) => AlertDialog(
                    title: const Text('¿Guardar producto?'),
                    content: Text(producto == null
                        ? 'Se creará "${nombreCtrl.text.trim()}" con el código ${skuCtrl.text.trim()}.'
                        : 'Se actualizará "${nombreCtrl.text.trim()}".'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(cCtx, false), child: const Text('Cancelar')),
                      FilledButton(onPressed: () => Navigator.pop(cCtx, true), child: const Text('Guardar')),
                    ],
                  ),
                );
                if (okSave != true) return;
                final err = producto == null
                    ? await inv.crearProducto(
                        sku: skuCtrl.text.trim(),
                        nombre: nombreCtrl.text.trim(),
                        descripcion: descCtrl.text.trim(),
                        precio: double.parse(precioCtrl.text.trim()),
                        stockInicial: int.parse(stockIniCtrl.text.trim()),
                        stockMinimo: int.parse(stockMinCtrl.text.trim()),
                        categoriaId: categoriaId,
                      )
                    : await inv.actualizarProducto(
                        producto.id,
                        sku: skuCtrl.text.trim(),
                        nombre: nombreCtrl.text.trim(),
                        descripcion: descCtrl.text.trim(),
                        precio: double.parse(precioCtrl.text.trim()),
                        stockMinimo: int.parse(stockMinCtrl.text.trim()),
                        categoriaId: categoriaId,
                      );
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        err ??
                            (producto == null
                                ? 'Producto creado'
                                : 'Producto actualizado'),
                      ),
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

  Future<void> _mostrarMovimientoRapido(Producto producto) async {
    final inv = context.read<InventarioProvider>();
    final formKey = GlobalKey<FormState>();
    final cantidadCtrl = TextEditingController(text: '1');
    final motivoCtrl = TextEditingController();
    String tipo = 'ENTRADA';

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text('Movimiento: ${producto.nombre}'),
          content: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  'Stock disponible: ${producto.stockActual} unidades',
                  variant: AppTextVariant.caption,
                ),
                const SizedBox(height: 12),
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(
                      value: 'ENTRADA',
                      label: Text('Entrada (+)'),
                      icon: Icon(Icons.arrow_downward_rounded),
                    ),
                    ButtonSegment(
                      value: 'SALIDA',
                      label: Text('Salida (-)'),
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
                  hint: 'Ej. Reposición o despacho',
                ),
              ],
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
final cant = int.parse(cantidadCtrl.text.trim());
                final esEnt = tipo == 'ENTRADA';
                final okMov = await showDialog<bool>(
                  context: ctx,
                  builder: (cCtx) => AlertDialog(
                    title: Text(esEnt ? '¿Registrar la entrada?' : '¿Registrar la salida?'),
                    content: Text(esEnt
                        ? 'Se sumarán $cant uds a "${producto.nombre}". Los movimientos no se pueden editar ni eliminar.'
                        : 'Se descontarán $cant uds de "${producto.nombre}". Los movimientos no se pueden editar ni eliminar.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(cCtx, false), child: const Text('Cancelar')),
                      FilledButton(onPressed: () => Navigator.pop(cCtx, true), child: const Text('Registrar')),
                    ],
                  ),
                );
                if (okMov != true) return;
final err = await inv.registrarMovimiento(
productoId: producto.id,
tipo: tipo,
cantidad: int.parse(cantidadCtrl.text.trim()),
motivo: motivoCtrl.text.trim(),
);
if (ctx.mounted) {
Navigator.pop(ctx);
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(err ?? 'Movimiento registrado con éxito'),
),
);
}
},
child: const Text('Confirmar'),
),
],
),
),
);
}
@override
Widget build(BuildContext context) {
final auth = context.watch<AuthProvider>();
final inv = context.watch<InventarioProvider>();

return MainScaffoldTemplate(
title: 'Inventario (${auth.usuario?.rol ?? ''})',
currentIndex: 0,
onDestinationSelected: (i) {
        if (i == 3) { context.go('/perfil'); return; }
if (i == 1) context.go('/categorias');
if (i == 2) context.go('/movimientos');
        if (i == 3) context.go('/perfil');
},
actions: [
IconButton(
tooltip: 'Cerrar sesión',
icon: const Icon(Icons.logout_rounded),
onPressed: () async {
await auth.logout();
if (context.mounted) context.go('/login');
},
),
],
floatingActionButton: auth.isAdmin
? FloatingActionButton.extended(
onPressed: () => _mostrarDialogoProducto(),
icon: const Icon(Icons.add_rounded),
label: const Text('Producto'),
)
: null,
body: RefreshIndicator(
onRefresh: inv.cargarProductos,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
Row(
children: [
Expanded(
child: StatCardMolecule(
title: 'Productos',
value: '${inv.totalProductos}',
icon: Icons.inventory_2_rounded,
),
),
const SizedBox(width: 10),
Expanded(
child: StatCardMolecule(
title: 'Bajo Stock',
value: '${inv.totalBajoStock}',
icon: Icons.warning_amber_rounded,
color: const Color(0xFFD97706),
),
),
],
),
const SizedBox(height: 12),
SearchBarMolecule(
controller: _searchController,
hint: 'Buscar por nombre o SKU',
onChanged: inv.setBusqueda,
),
const SizedBox(height: 8),
SingleChildScrollView(
scrollDirection: Axis.horizontal,
child: Row(
children: [
FilterChip(
label: const Text('Solo bajo stock'),
selected: inv.soloBajoStock,
onSelected: inv.toggleBajoStock,
),
const SizedBox(width: 8),
ChoiceChip(
label: const Text('Todas'),
selected: inv.categoriaFiltroId == null,
onSelected: (_) => inv.setCategoriaFiltro(null),
),
...inv.categorias.map(
(c) => Padding(
padding: const EdgeInsets.only(left: 8),
child: ChoiceChip(
label: Text(c.nombre),
selected: inv.categoriaFiltroId == c.id,
onSelected: (_) => inv.setCategoriaFiltro(c.id),
),
),
),
],
),
),
const SizedBox(height: 12),
if (inv.error != null) ...[
ErrorBannerMolecule(
message: inv.error!,
onRetry: inv.cargarProductos,
),
const SizedBox(height: 12),
],
if (inv.loadingProductos)
const Padding(
padding: EdgeInsets.all(32),
child: AppLoader(message: 'Consultando productos...'),
)
else if (inv.productos.isEmpty)
EmptyStateMolecule(
icon: Icons.inventory_2_outlined,
title: 'Sin productos registrados',
subtitle: auth.isAdmin
? 'Toca el botón + Producto para agregar tu primer artículo.'
: 'No hay productos que coincidan con los filtros.',
actionLabel: auth.isAdmin ? 'Crear producto' : null,
onAction: auth.isAdmin ? () => _mostrarDialogoProducto() : null,
)
else
...inv.productos.map(
(p) => ProductoCardOrganism(
sku: p.sku,
nombre: p.nombre,
categoriaNombre: p.categoriaNombre,
precio: p.precio,
stockActual: p.stockActual,
stockMinimo: p.stockMinimo,
canEdit: auth.isAdmin,
onTap: () => _mostrarMovimientoRapido(p),
onEdit: () => _mostrarDialogoProducto(producto: p),
onDelete: () async {
final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('¿Eliminar producto?'),
                        content: Text('Se eliminará "${p.nombre}". Esta acción no se puede deshacer.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancelar')),
                          FilledButton(
                            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error, foregroundColor: Theme.of(ctx).colorScheme.onError),
                            onPressed: () => Navigator.pop(ctx, true),
                            child: const Text('Eliminar'),
                          ),
                        ],
                      ),
                    );
                    if (ok != true) return;
                    final err = await inv.eliminarProducto(p.id);
if (context.mounted) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text(err ?? 'Producto eliminado')),
);
}
},
),
),
],
),
),
);
}
}
