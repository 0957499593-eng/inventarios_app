import 'package:flutter/material.dart';
import '../atoms/app_text_field.dart';

class SearchBarMolecule extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback? onClear;

  const SearchBarMolecule({
    super.key,
    required this.controller,
    this.hint = 'Buscar...',
    required this.onChanged,
    this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      label: hint,
      prefixIcon: Icons.search_rounded,
      onChanged: onChanged,
      suffixIcon: controller.text.isNotEmpty
          ? IconButton(
              icon: const Icon(Icons.clear_rounded),
              onPressed: () {
                controller.clear();
                onChanged('');
                onClear?.call();
              },
            )
          : null,
    );
  }
}
