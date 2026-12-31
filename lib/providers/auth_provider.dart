import 'package:flutter/foundation.dart';
import '../core/network/api_client.dart';
import '../models/usuario.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService;
  final ApiClient _apiClient;

  Usuario? _usuario;
  bool _isLoading = false;
  bool _isCheckingSession = true;
  String? _error;

  AuthProvider(this._authService, this._apiClient);

  Usuario? get usuario => _usuario;
  bool get isAuthenticated => _usuario != null;
  bool get isAdmin => _usuario?.isAdmin ?? false;
  bool get isLoading => _isLoading;
  bool get isCheckingSession => _isCheckingSession;
  String? get error => _error;

  Future<void> checkSession() async {
    _isCheckingSession = true;
    notifyListeners();
    try {
      final token = await _apiClient.readToken();
      if (token != null && token.isNotEmpty) {
        _usuario = await _authService.me();
      }
    } catch (_) {
      await _authService.logout();
      _usuario = null;
    } finally {
      _isCheckingSession = false;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await _authService.login(email.trim(), password);
      _usuario = res.usuario;
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String nombre,
    required String email,
    required String password,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final res = await _authService.register(
        nombre: nombre.trim(),
        email: email.trim(),
        password: password,
      );
      _usuario = res.usuario;
      return true;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _usuario = null;
    _error = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
