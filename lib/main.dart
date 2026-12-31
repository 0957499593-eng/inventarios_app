import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'ui/pages/galeria_atomos_page.dart';
void main() {
runApp(const InventariosApp());
}
class InventariosApp extends StatelessWidget {
const InventariosApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
title: 'Gestión de Inventarios',
debugShowCheckedModeBanner: false,
theme: AppTheme.lightTheme,
darkTheme: AppTheme.darkTheme,
themeMode: ThemeMode.system,
home: const GaleriaAtomosPage(),
);
}
}
