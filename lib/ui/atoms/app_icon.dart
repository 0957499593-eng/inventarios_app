import 'package:flutter/material.dart';

class AppIcon extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color? color;
  final bool withContainer;

  const AppIcon(
    this.icon, {
    super.key,
    this.size = 22,
    this.color,
    this.withContainer = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedColor = color ?? colorScheme.primary;

    if (!withContainer) {
      return Icon(icon, size: size, color: resolvedColor);
    }

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: resolvedColor.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: size, color: resolvedColor),
    );
  }
}
