import 'package:dio/dio.dart';

class DioClient {
  final Dio dio;
  final String Function() getToken;

  DioClient({
    required this.getToken,
    String? baseUrl,
  }) : dio = Dio(BaseOptions(
          baseUrl: baseUrl ?? 'http://localhost:5000/api',
          connectTimeout: const Duration(seconds: 10),
          receiveTimeout: const Duration(seconds: 10),
          headers: {
            'Content-Type': 'application/json',
          },
        )) {
    _setupInterceptors();
  }

  void _setupInterceptors() {
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Injetar token JWT
          final token = getToken();
          if (token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          return handler.next(options);
        },
        onError: (error, handler) {
          // Tratar erro 401
          if (error.response?.statusCode == 401) {
            // Redirecionar para login será feito pelo controller
          }
          return handler.next(error);
        },
      ),
    );

    // Logging interceptor (apenas para desenvolvimento)
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      logPrint: (obj) => print(obj),
    ));
  }
}
