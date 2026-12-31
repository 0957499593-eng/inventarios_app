import 'package:flutter/material.dart';
import '../atoms/app_button.dart';
import '../atoms/app_icon.dart';
import '../atoms/app_text.dart';

class EmptyStateMolecule extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  const EmptyStateMolecule({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(icon, size: 48, withContainer: true),
            const SizedBox(height: 16),
            AppText(
              title,
              variant: AppTextVariant.subtitle,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            AppText(
              subtitle,
              variant: AppTextVariant.caption,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: 16),
              AppButton(
                label: actionLabel!,
                icon: Icons.add_rounded,
                onPressed: onAction,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
