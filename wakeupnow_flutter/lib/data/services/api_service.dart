import 'package:dio/dio.dart';
import '../../domain/dto/auth_response_dto.dart';
import '../../domain/dto/login_request_dto.dart';
import '../../domain/dto/register_request_dto.dart';

class ApiService {
  final Dio _dio;
  final String baseUrl;

  ApiService(this._dio, {this.baseUrl = '/api'}) {
    _dio.options.baseUrl = baseUrl;
  }

  Future<AuthResponseDto> login(LoginRequestDto request) async {
    final response = await _dio.post(
      '/auth/login',
      data: request.toJson(),
    );
    return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
  }

  Future<AuthResponseDto> register(RegisterRequestDto request) async {
    final response = await _dio.post(
      '/auth/register',
      data: request.toJson(),
    );
    return AuthResponseDto.fromJson(response.data as Map<String, dynamic>);
  }
}
