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
State createState() => _CategoriasPageState();
}
class CategoriasPageState extends State {
@override
void initState() {
super.initState();
WidgetsBinding.instance.addPostFrameCallback(() {
context.read().cargarCategorias();
});
}
Future _mostrarDialogoCategoria({Categoria? categoria}) async {
final inv = context.read();
final formKey = GlobalKey();
final nombreCtrl = TextEditingController(text: categoria?.nombre ?? '');
final descCtrl = TextEditingController(text: categoria?.descripcion ?? '');
await showDialog(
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
final auth = context.watch();
final inv = context.watch();
return MainScaffoldTemplate(
title: 'Categorías',
currentIndex: 1,
onDestinationSelected: (i) {
if (i == 0) context.go('/productos');
if (i == 2) context.go('/movimientos');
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
