import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/network/api_client.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/inventario_provider.dart';
import 'services/auth_service.dart';
import 'services/categorias_service.dart';
import 'services/movimientos_service.dart';
import 'services/productos_service.dart';
void main() {
WidgetsFlutterBinding.ensureInitialized();
runApp(const InventariosApp());
}
class InventariosApp extends StatefulWidget {
const InventariosApp({super.key});
@override
State<InventariosApp> createState() => _InventariosAppState();
}
class _InventariosAppState extends State<InventariosApp> {
late final ApiClient _apiClient;
late final AuthProvider _authProvider;
late final InventarioProvider _inventarioProvider;
@override
void initState() {
super.initState();
_apiClient = ApiClient();
_authProvider = AuthProvider(AuthService(_apiClient), _apiClient)
..checkSession();
_inventarioProvider = InventarioProvider(
CategoriasService(_apiClient),
ProductosService(_apiClient),
MovimientosService(_apiClient),
);
}
@override
Widget build(BuildContext context) {
final router = createAppRouter(_authProvider);
return MultiProvider(
providers: [
ChangeNotifierProvider.value(value: _authProvider),
ChangeNotifierProvider.value(value: _inventarioProvider),
],
child: MaterialApp.router(
title: 'Gestión de Inventarios',
debugShowCheckedModeBanner: false,
theme: AppTheme.lightTheme,
darkTheme: AppTheme.darkTheme,
themeMode: ThemeMode.system,
routerConfig: router,
),
);
}
}
