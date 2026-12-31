import 'package:flutter/material.dart';

enum AppBadgeVariant { ok, warning, danger, info }

class AppBadge extends StatelessWidget {
  final String label;
  final AppBadgeVariant variant;
  final IconData? icon;

  const AppBadge({
    super.key,
    required this.label,
    this.variant = AppBadgeVariant.info,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (bgColor, fgColor) = switch (variant) {
      AppBadgeVariant.ok => (
          const Color(0xFFDCFCE7),
          const Color(0xFF166534),
        ),
      AppBadgeVariant.warning => (
          const Color(0xFFFEF3C7),
          const Color(0xFF92400E),
        ),
      AppBadgeVariant.danger => (
          colorScheme.errorContainer,
          colorScheme.onErrorContainer,
        ),
      AppBadgeVariant.info => (
          colorScheme.primaryContainer,
          colorScheme.onPrimaryContainer,
        ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: fgColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: fgColor,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
