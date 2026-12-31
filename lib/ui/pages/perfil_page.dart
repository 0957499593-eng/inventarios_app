import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../ui.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  Future<void> _confirmarLogout(BuildContext context, AuthProvider auth) async {
    final salir = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('¿Cerrar sesión?'),
        content: const Text(
          'Tendrás que iniciar sesión de nuevo para continuar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
              foregroundColor: Theme.of(ctx).colorScheme.onError,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Cerrar sesión'),
          ),
        ],
      ),
    );

    if (salir == true && context.mounted) {
      await auth.logout();
      if (context.mounted) context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.usuario;
    final isAdmin = auth.isAdmin;

    return MainScaffoldTemplate(
      title: 'Perfil',
      currentIndex: 3,
      onDestinationSelected: (i) {
        if (i == 0) context.go('/productos');
        if (i == 1) context.go('/categorias');
        if (i == 2) context.go('/movimientos');
      },
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const AppIcon(
                  Icons.person_rounded,
                  size: 48,
                  withContainer: true,
                ),
                const SizedBox(height: 16),
                AppText(
                  user?.nombre ?? 'Usuario',
                  variant: AppTextVariant.title,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                AppText(
                  user?.email ?? '',
                  variant: AppTextVariant.caption,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                AppBadge(
                  label: user?.rol ?? 'BODEGUERO',
                  variant: AppBadgeVariant.info,
                  icon: isAdmin ? Icons.shield_outlined : Icons.badge_outlined,
                ),
                const SizedBox(height: 24),
                AppButton(
                  label: 'Cerrar sesión',
                  icon: Icons.logout_rounded,
                  variant: AppButtonVariant.secondary,
                  onPressed: () => _confirmarLogout(context, auth),
                ),
                const SizedBox(height: 20),
                AppText(
                  isAdmin
                      ? 'Puedes crear, editar y eliminar categorías y productos, y registrar movimientos.'
                      : 'Puedes consultar todo y registrar movimientos. No puedes crear, editar ni eliminar.',
                  variant: AppTextVariant.caption,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
