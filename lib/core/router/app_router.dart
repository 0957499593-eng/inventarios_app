import 'package:go_router/go_router.dart';
import '../../ui/pages/prototipo_pages.dart';
final appRouter = GoRouter(
initialLocation: '/productos',
routes: [
GoRoute(
path: '/productos',
builder: (context, state) => const PrototipoProductosPage(),
),
GoRoute(
path: '/categorias',
builder: (context, state) => const PrototipoCategoriasPage(),
),
GoRoute(
path: '/movimientos',
builder: (context, state) => const PrototipoMovimientosPage(),
),
],
);
