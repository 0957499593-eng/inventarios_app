import 'package:flutter/material.dart';
import '../atoms/app_button.dart';
import '../atoms/app_text.dart';

class ErrorBannerMolecule extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;

  const ErrorBannerMolecule({
    super.key,
    required this.message,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      color: colorScheme.errorContainer,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(Icons.error_outline, color: colorScheme.onErrorContainer),
            const SizedBox(width: 12),
            Expanded(
              child: AppText(
                message,
                color: colorScheme.onErrorContainer,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(width: 8),
              AppButton(
                label: 'Reintentar',
                variant: AppButtonVariant.secondary,
                onPressed: onRetry,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
