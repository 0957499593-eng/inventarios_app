import 'package:flutter/material.dart';
import '../atoms/app_icon.dart';
import '../atoms/app_text.dart';

class CategoriaCardOrganism extends StatelessWidget {
  final String nombre;
  final String? descripcion;
  final bool canEdit;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const CategoriaCardOrganism({
    super.key,
    required this.nombre,
    this.descripcion,
    this.canEdit = false,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: const AppIcon(Icons.category_rounded, withContainer: true),
        title: AppText(nombre, variant: AppTextVariant.subtitle),
        subtitle: (descripcion != null && descripcion!.isNotEmpty)
            ? AppText(descripcion!, variant: AppTextVariant.caption)
            : null,
        trailing: canEdit
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit_outlined),
                    onPressed: onEdit,
                  ),
                  IconButton(
                    icon: Icon(
                      Icons.delete_outline,
                      color: Theme.of(context).colorScheme.error,
                    ),
onPressed: onDelete,
),
],
)
: null,
),
);
}
}
