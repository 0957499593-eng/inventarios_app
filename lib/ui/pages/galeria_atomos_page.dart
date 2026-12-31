import 'package:flutter/material.dart';
import '../ui.dart';

class GaleriaAtomosPage extends StatefulWidget {
  const GaleriaAtomosPage({super.key});

  @override
  State<GaleriaAtomosPage> createState() => _GaleriaAtomosPageState();
}

class _GaleriaAtomosPageState extends State<GaleriaAtomosPage> {
  final _searchController = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galería de Átomos - Inventarios'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const AppText('Tipografía (AppText)', variant: AppTextVariant.title),
          const SizedBox(height: 8),
          const AppText('Subtítulo de sección', variant: AppTextVariant.subtitle),
          const AppText('Texto de cuerpo estándar para tarjetas y detalles.'),
          const AppText('Texto auxiliar / caption', variant: AppTextVariant.caption),
          const Divider(height: 32),
          const AppText('Botones (AppButton)', variant: AppTextVariant.title),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              AppButton(
                label: 'Guardar',
                icon: Icons.save_rounded,
                isLoading: _loading,
                onPressed: () {
                  setState(() => _loading = !_loading);
                },
              ),
              AppButton(
                label: 'Cancelar',
                variant: AppButtonVariant.secondary,
                onPressed: () {},
              ),
              AppButton(
label: 'Eliminar',
icon: Icons.delete_outline,
variant: AppButtonVariant.danger,
onPressed: () {},
),
],
),
const Divider(height: 32),
const AppText('Campos de Texto (AppTextField)', variant: AppTextVariant.title),
const SizedBox(height: 8),
AppTextField(
controller: _searchController,
label: 'Buscar producto o SKU',
hint: 'Ej. SKU-001',
prefixIcon: Icons.search_rounded,
),
const Divider(height: 32),
const AppText('Badges de Estado (AppBadge)', variant: AppTextVariant.title),
const SizedBox(height: 8),
const Wrap(
spacing: 8,
runSpacing: 8,
children: [
AppBadge(label: 'Stock OK', variant: AppBadgeVariant.ok, icon: Icons.check_circle),
AppBadge(label: 'Bajo Stock', variant: AppBadgeVariant.warning, icon: Icons.warning_amber),
AppBadge(label: 'Sin Stock', variant: AppBadgeVariant.danger, icon: Icons.error_outline),
AppBadge(label: 'ADMIN', variant: AppBadgeVariant.info, icon: Icons.shield),
],
),
const Divider(height: 32),
const AppText('Íconos y Loader', variant: AppTextVariant.title),
const SizedBox(height: 12),
const Row(
children: [
AppIcon(Icons.inventory_2_rounded, withContainer: true),
SizedBox(width: 12),
AppIcon(Icons.category_rounded, withContainer: true),
SizedBox(width: 12),
AppIcon(Icons.swap_vert_rounded, withContainer: true),
],
),
const SizedBox(height: 20),
const AppLoader(message: 'Cargando inventario...'),
],
),
);
}
}
