import 'package:flutter/material.dart';
import '../atoms/app_badge.dart';
import '../atoms/app_icon.dart';
import '../atoms/app_text.dart';
class MovimientoTileOrganism extends StatelessWidget {
final String productoNombre;
final String sku;
final String tipo;
final int cantidad;
final String? motivo;
final String fecha;
final String? usuarioNombre;
const MovimientoTileOrganism({
super.key,
required this.productoNombre,
required this.sku,
required this.tipo,
required this.cantidad,
this.motivo,
required this.fecha,
this.usuarioNombre,
});
@override
Widget build(BuildContext context) {
final esEntrada = tipo == 'ENTRADA';
return Card(
margin: const EdgeInsets.only(bottom: 10),
child: ListTile(
contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
leading: AppIcon(
esEntrada ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
color: esEntrada ? const Color(0xFF166534) : const Color(0xFFB91C1C),
withContainer: true,
),
title: AppText(productoNombre, variant: AppTextVariant.subtitle),
subtitle: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
AppText('$sku • $fecha', variant: AppTextVariant.caption),
if (motivo != null && motivo!.isNotEmpty)
AppText('Motivo: $motivo', variant: AppTextVariant.caption),
if (usuarioNombre != null && usuarioNombre!.isNotEmpty)
AppText('Por: $usuarioNombre', variant: AppTextVariant.caption),
],
),
trailing: AppBadge(
label: '${esEntrada ? '+' : '-'}$cantidad',
variant: esEntrada ? AppBadgeVariant.ok : AppBadgeVariant.danger,
),
),
);
}
}
