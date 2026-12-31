import 'package:flutter/material.dart';

enum AppTextVariant { title, subtitle, body, caption }

class AppText extends StatelessWidget {
  final String text;
  final AppTextVariant variant;
  final Color? color;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextAlign? textAlign;
  final FontWeight? fontWeight;

  const AppText(
    this.text, {
    super.key,
    this.variant = AppTextVariant.body,
    this.color,
    this.maxLines,
    this.overflow,
    this.textAlign,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final baseStyle = switch (variant) {
      AppTextVariant.title => textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      AppTextVariant.subtitle => textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      AppTextVariant.body => textTheme.bodyMedium,
      AppTextVariant.caption => textTheme.bodySmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
    };

    return Text(
      text,
      maxLines: maxLines,
      overflow: overflow,
      textAlign: textAlign,
      style: baseStyle?.copyWith(
        color: color,
        fontWeight: fontWeight ?? baseStyle.fontWeight,
      ),
    );
  }
}
