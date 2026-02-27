import 'dart:async';
import 'package:flutter_modular/flutter_modular.dart';
import '../services/service_locator.dart';
import '../../data/repositories/auth_repository.dart';

class AuthGuard extends RouteGuard {
  AuthGuard() : super(redirectTo: '/');

  @override
  FutureOr<bool> canActivate(String path, ModularRoute route) async {
    final authRepo = getIt<AuthRepository>();
    final isAuth = await authRepo.isAuthenticated();
    return isAuth;
  }
}
