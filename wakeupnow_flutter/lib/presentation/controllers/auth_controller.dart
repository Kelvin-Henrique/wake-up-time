import 'package:flutter/foundation.dart';
import '../../data/repositories/auth_repository.dart';
import '../../domain/models/user_model.dart';

class AuthController extends ChangeNotifier {
  final AuthRepository _authRepository;

  AuthController(this._authRepository);

  UserModel? _user;
  UserModel? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  bool _isAuthenticated = false;
  bool get isAuthenticated => _isAuthenticated;

  void _setUser(UserModel? value) {
    _user = value;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? value) {
    _errorMessage = value;
    notifyListeners();
  }

  void _setAuthenticated(bool value) {
    _isAuthenticated = value;
    notifyListeners();
  }

  Future<void> login(String email, String senha) async {
    _setLoading(true);
    _setError(null);

    try {
      final response = await _authRepository.login(email, senha);
      _setUser(response.user);
      _setAuthenticated(true);
    } catch (e) {
      _setError('Erro ao fazer login. Tente novamente.');
      _setAuthenticated(false);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> register({
    required String nome,
    required String sobrenome,
    required String email,
    required String senha,
    required String confirmarSenha,
    String? whatsapp,
    String? cpf,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final response = await _authRepository.register(
        nome: nome,
        sobrenome: sobrenome,
        email: email,
        senha: senha,
        confirmarSenha: confirmarSenha,
        whatsapp: whatsapp,
        cpf: cpf,
      );
      _setUser(response.user);
      _setAuthenticated(true);
    } catch (e) {
      _setError('Erro ao criar conta. Tente novamente.');
      _setAuthenticated(false);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    _setUser(null);
    _setAuthenticated(false);
  }

  Future<void> checkAuthentication() async {
    final isAuth = await _authRepository.isAuthenticated();
    _setAuthenticated(isAuth);
    if (isAuth) {
      final storedUser = await _authRepository.getStoredUser();
      _setUser(storedUser);
    }
  }
}
