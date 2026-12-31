import 'package:flutter/material.dart';
import '../atoms/app_badge.dart';
import '../atoms/app_text.dart';

class ProductoCardOrganism extends StatelessWidget {
  final String sku;
  final String nombre;
  final String categoriaNombre;
  final double precio;
  final int stockActual;
  final int stockMinimo;
  final bool canEdit;
  final VoidCallback? onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const ProductoCardOrganism({
    super.key,
    required this.sku,
    required this.nombre,
    required this.categoriaNombre,
    required this.precio,
    required this.stockActual,
    required this.stockMinimo,
    this.canEdit = false,
    this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final badge = stockActual == 0
        ? const AppBadge(
            label: 'Sin stock',
            variant: AppBadgeVariant.danger,
            icon: Icons.error_outline,
          )
        : stockActual <= stockMinimo
            ? AppBadge(
                label: 'Bajo ($stockActual)',
                variant: AppBadgeVariant.warning,
                icon: Icons.warning_amber_rounded,
              )
            : AppBadge(
                label: 'Stock: $stockActual',
                variant: AppBadgeVariant.ok,
                icon: Icons.check_circle_outline,
              );

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          '$sku • $categoriaNombre',
                          variant: AppTextVariant.caption,
                        ),
                        const SizedBox(height: 2),
                        AppText(nombre, variant: AppTextVariant.subtitle),
                      ],
                    ),
                  ),
                  badge,
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  AppText(
                    '\$${precio.toStringAsFixed(2)}',
                    variant: AppTextVariant.title,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const Spacer(),
                  if (canEdit) ...[
                    IconButton(
                      tooltip: 'Editar producto',
                      icon: const Icon(Icons.edit_outlined),
                      onPressed: onEdit,
                    ),
                    IconButton(
                      tooltip: 'Eliminar producto',
                      icon: Icon(
                        Icons.delete_outline,
                        color: Theme.of(context).colorScheme.error,
                      ),
                      onPressed: onDelete,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
