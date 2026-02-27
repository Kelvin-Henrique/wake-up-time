import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../data/network/dio_client.dart';
import '../../data/services/api_service.dart';
import '../../data/repositories/auth_repository.dart';
import '../../presentation/controllers/auth_controller.dart';
import '../../presentation/controllers/home_controller.dart';

final getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // Storage
  getIt.registerLazySingleton<FlutterSecureStorage>(
    () => const FlutterSecureStorage(),
  );

  // Network
  getIt.registerLazySingleton<DioClient>(
    () => DioClient(
      getToken: () {
        // Retornar o token de forma síncrona (simplificado)
        return '';
      },
      baseUrl: 'http://localhost:5000/api',
    ),
  );

  // API Service
  getIt.registerLazySingleton<ApiService>(
    () => ApiService(getIt<DioClient>().dio),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(
      getIt<ApiService>(),
      getIt<FlutterSecureStorage>(),
    ),
  );

  // Controllers
  getIt.registerLazySingleton<AuthController>(
    () => AuthController(getIt<AuthRepository>()),
  );

  getIt.registerLazySingleton<HomeController>(
    () => HomeController(getIt<AuthRepository>()),
  );
}
