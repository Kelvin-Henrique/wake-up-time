import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:wakeupnow_flutter/core/guards/auth_guard.dart';
import 'package:wakeupnow_flutter/presentation/pages/auth/login_page.dart';
import 'package:wakeupnow_flutter/presentation/pages/home/home_page.dart';
import 'package:wakeupnow_flutter/presentation/pages/payment/payment_page.dart';
import 'package:wakeupnow_flutter/presentation/pages/upload/upload_page.dart';
import 'package:wakeupnow_flutter/presentation/pages/videos/videos_page.dart';
import 'core/services/service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inicializar Service Locator
  await setupServiceLocator();
  
  runApp(ModularApp(
    module: AppModule(),
    child: const MainApp(),
  ));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'WakeUpNow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0E12),
        colorScheme: ColorScheme.dark(
          primary: const Color(0xFFC8C8C8),
          secondary: const Color(0xFFA0A8B0),
          surface: const Color(0xFF16171D),
          background: const Color(0xFF0D0E12),
          error: const Color(0xFFEF4444),
        ),
        fontFamily: 'Inter',
      ),
      routeInformationParser: Modular.routeInformationParser,
      routerDelegate: Modular.routerDelegate,
    );
  }
}

class AppModule extends Module {
  @override
  void routes(r) {
    r.module('/', module: AuthModule());
    r.module('/home', module: HomeModule());
  }
}

// Módulo de Autenticação
class AuthModule extends Module {
  @override
  void binds(i) {
    // Controllers são criados através do Service Locator
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const LoginPage());
  }
}

// Módulo Home
class HomeModule extends Module {
  @override
  void binds(i) {
    // Controllers são criados através do Service Locator
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const HomePage(), guards: [AuthGuard()]);
    r.child('/videos', child: (context) => const VideosPage(), guards: [AuthGuard()]);
    r.child('/upload', child: (context) => const UploadPage(), guards: [AuthGuard()]);
    r.child('/payment', child: (context) => const PaymentPage(), guards: [AuthGuard()]);
  }
}

