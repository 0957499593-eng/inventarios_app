import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../ui.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.register(
      nombre: _nombreController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );
    if (ok && mounted) {
      context.go('/productos');
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Crear cuenta')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AppText(
                      'Registro de Bodeguero',
                      variant: AppTextVariant.title,
                    ),
                    const SizedBox(height: 6),
                    const AppText(
                      'Crea tu cuenta para consultar inventario y registrar movimientos.',
                      variant: AppTextVariant.caption,
                    ),
                    const SizedBox(height: 20),
                    if (auth.error != null) ...[
                      ErrorBannerMolecule(message: auth.error!),
                      const SizedBox(height: 16),
                    ],
                    AppTextField(
                      controller: _nombreController,
label: 'Nombre completo',
prefixIcon: Icons.person_outline_rounded,
validator: (v) =>
(v == null || v.trim().isEmpty) ? 'Obligatorio' : null,
),
const SizedBox(height: 14),
AppTextField(
controller: _emailController,
label: 'Correo electrónico',
prefixIcon: Icons.email_outlined,
keyboardType: TextInputType.emailAddress,
validator: (v) {
if (v == null || !v.contains('@')) {
return 'Correo inválido';
}
return null;
},
),
const SizedBox(height: 14),
AppTextField(
controller: _passwordController,
label: 'Contraseña (mín. 6 caracteres)',
prefixIcon: Icons.lock_outline_rounded,
obscureText: true,
validator: (v) =>
(v == null || v.length < 6) ? 'Mínimo 6 caracteres' : null,
),
const SizedBox(height: 22),
AppButton(
label: 'Registrarme',
icon: Icons.person_add_alt_1_rounded,
isLoading: auth.isLoading,
fullWidth: true,
onPressed: _submit,
),
const SizedBox(height: 12),
TextButton(
onPressed: () {
auth.clearError();
context.go('/login');
},
child: const Text('¿Ya tienes cuenta? Inicia sesión'),
),
],
),
),
),
),
),
),
);
}
}
