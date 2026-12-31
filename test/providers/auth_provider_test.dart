import 'package:flutter_test/flutter_test.dart';
import 'package:inventarios_app/core/network/api_client.dart';
import 'package:inventarios_app/providers/auth_provider.dart';
import 'package:inventarios_app/services/auth_service.dart';

void main() {
  test('AuthProvider inicia sin sesión autenticada y sin error', () {
    final client = ApiClient();
    final provider = AuthProvider(AuthService(client), client);

    expect(provider.isAuthenticated, isFalse);
    expect(provider.isAdmin, isFalse);
    expect(provider.error, isNull);
  });
}
