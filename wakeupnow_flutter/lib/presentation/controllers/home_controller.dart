import 'package:flutter/foundation.dart';
import '../../data/repositories/auth_repository.dart';
import '../../domain/models/user_model.dart';

class HomeController extends ChangeNotifier {
  final AuthRepository _authRepository;

  HomeController(this._authRepository);

  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setCurrentUser(UserModel? value) {
    _currentUser = value;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> loadUserData() async {
    _setLoading(true);
    try {
      final user = await _authRepository.getStoredUser();
      _setCurrentUser(user);
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    _setCurrentUser(null);
  }
}
