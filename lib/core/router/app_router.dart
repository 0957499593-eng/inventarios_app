import 'package:go_router/go_router.dart';
import '../../providers/auth_provider.dart';
import '../../ui/pages/categorias_page.dart';
import '../../ui/pages/login_page.dart';
import '../../ui/pages/movimientos_page.dart';
import '../../ui/pages/perfil_page.dart';
import '../../ui/pages/productos_page.dart';
import '../../ui/pages/register_page.dart';

GoRouter createAppRouter(AuthProvider authProvider) {
  return GoRouter(
    initialLocation: '/login',
    refreshListenable: authProvider,
    redirect: (context, state) {
      final loggedIn = authProvider.isAuthenticated;
      final loggingIn = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';

      if (!loggedIn && !loggingIn) return '/login';
      if (loggedIn && loggingIn) return '/productos';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/productos',
        builder: (context, state) => const ProductosPage(),
      ),
      GoRoute(
        path: '/categorias',
        builder: (context, state) => const CategoriasPage(),
      ),
      GoRoute(
        path: '/movimientos',
        builder: (context, state) => const MovimientosPage(),
      ),
      GoRoute(
        path: '/perfil',
        builder: (context, state) => const PerfilPage(),
      ),
    ],
  );
}
