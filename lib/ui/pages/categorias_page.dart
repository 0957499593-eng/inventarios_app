import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../models/categoria.dart';
import '../../providers/auth_provider.dart';
import '../../providers/inventario_provider.dart';
import '../ui.dart';
class CategoriasPage extends StatefulWidget {
const CategoriasPage({super.key});
@override
State<CategoriasPage> createState() => _CategoriasPageState();
}
class _CategoriasPageState extends State<CategoriasPage> {
@override
void initState() {
super.initState();
WidgetsBinding.instance.addPostFrameCallback((_) {
context.read<InventarioProvider>().cargarCategorias();
});
}
Future<void> _mostrarDialogoCategoria({Categoria? categoria}) async {
final inv = context.read<InventarioProvider>();
final formKey = GlobalKey<FormState>();
final nombreCtrl = TextEditingController(text: categoria?.nombre ?? '');
final descCtrl = TextEditingController(text: categoria?.descripcion ?? '');
await showDialog<void>(
context: context,
builder: (ctx) => AlertDialog(
title: Text(categoria == null ? 'Nueva Categoría' : 'Editar Categoría'),
content: Form(
key: formKey,
child: Column(
mainAxisSize: MainAxisSize.min,
children: [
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
final okCat = await showDialog<bool>(
                context: ctx,
                builder: (cCtx) => AlertDialog(
                  title: const Text('¿Guardar categoría?'),
                  content: Text(categoria == null
                      ? 'Se creará la categoría "${nombreCtrl.text.trim()}".'
                      : 'Se actualizará la categoría "${nombreCtrl.text.trim()}".'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(cCtx, false), child: const Text('Cancelar')),
                    FilledButton(onPressed: () => Navigator.pop(cCtx, true), child: const Text('Guardar')),
                  ],
                ),
              );
              if (okCat != true) return;
final err = categoria == null
? await inv.crearCategoria(
nombreCtrl.text.trim(),
descCtrl.text.trim(),
)
: await inv.actualizarCategoria(
categoria.id,
nombreCtrl.text.trim(),
descCtrl.text.trim(),
);
if (ctx.mounted) {
Navigator.pop(ctx);
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(
err ??
(categoria == null
? 'Categoría creada'
: 'Categoría actualizada'),
),
),
);
}
},
child: const Text('Guardar'),
),
],
),
);
}
@override
Widget build(BuildContext context) {
final auth = context.watch<AuthProvider>();
final inv = context.watch<InventarioProvider>();
return MainScaffoldTemplate(
title: 'Categorías',
currentIndex: 1,
onDestinationSelected: (i) {
        if (i == 3) { context.go('/perfil'); return; }
if (i == 0) context.go('/productos');
if (i == 2) context.go('/movimientos');
        if (i == 3) context.go('/perfil');
},
floatingActionButton: auth.isAdmin
? FloatingActionButton.extended(
onPressed: () => _mostrarDialogoCategoria(),
icon: const Icon(Icons.add_rounded),
label: const Text('Categoría'),
)
: null,
body: RefreshIndicator(
onRefresh: inv.cargarCategorias,
child: ListView(
padding: const EdgeInsets.all(16),
children: [
if (inv.loadingCategorias)
const Padding(
padding: EdgeInsets.all(32),
child: AppLoader(message: 'Cargando categorías...'),
)
else if (inv.categorias.isEmpty)
EmptyStateMolecule(
icon: Icons.category_outlined,
title: 'Sin categorías',
subtitle: 'Agrega categorías para clasificar tus productos.',
actionLabel: auth.isAdmin ? 'Nueva categoría' : null,
onAction:
auth.isAdmin ? () => _mostrarDialogoCategoria() : null,
)
else
...inv.categorias.map(
(c) => CategoriaCardOrganism(
nombre: c.nombre,
descripcion: c.descripcion,
canEdit: auth.isAdmin,
onEdit: () => _mostrarDialogoCategoria(categoria: c),
onDelete: () async {
final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: const Text('¿Eliminar categoría?'),
                        content: Text('Se eliminará la categoría "${c.nombre}". Esta acción no se puede deshacer.'),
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
                    final err = await inv.eliminarCategoria(c.id);
if (context.mounted) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(content: Text(err ?? 'Categoría eliminada')),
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
