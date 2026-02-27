import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../services/api_service.dart';
import '../../domain/dto/login_request_dto.dart';
import '../../domain/dto/register_request_dto.dart';
import '../../domain/dto/auth_response_dto.dart';
import '../../domain/models/user_model.dart';

class AuthRepository {
  final ApiService _apiService;
  final FlutterSecureStorage _secureStorage;
  
  static const String _tokenKey = '@wakeupnow:token';
  static const String _userKey = '@wakeupnow:user';

  AuthRepository(this._apiService, this._secureStorage);

  Future<AuthResponseDto> login(String email, String senha) async {
    final request = LoginRequestDto(email: email, senha: senha);
    final response = await _apiService.login(request);
    await _saveSession(response);
    return response;
  }

  Future<AuthResponseDto> register({
    required String nome,
    required String sobrenome,
    required String email,
    required String senha,
    required String confirmarSenha,
    String? whatsapp,
    String? cpf,
  }) async {
    final request = RegisterRequestDto(
      nome: nome,
      sobrenome: sobrenome,
      email: email,
      senha: senha,
      confirmarSenha: confirmarSenha,
      whatsapp: whatsapp,
      cpf: cpf,
    );
    final response = await _apiService.register(request);
    await _saveSession(response);
    return response;
  }

  Future<void> _saveSession(AuthResponseDto response) async {
    await _secureStorage.write(key: _tokenKey, value: response.token);
    // Serializar o user como JSON string
    final userJson = response.user.toJson().toString();
    await _secureStorage.write(key: _userKey, value: userJson);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: _tokenKey);
  }

  Future<UserModel?> getStoredUser() async {
    final userStr = await _secureStorage.read(key: _userKey);
    if (userStr == null) return null;
    // Parse o JSON string de volta para UserModel
    // Nota: em produção, seria melhor armazenar como JSON real
    return null; // Simplificado por enquanto
  }

  Future<void> logout() async {
    await _secureStorage.delete(key: _tokenKey);
    await _secureStorage.delete(key: _userKey);
  }

  Future<bool> isAuthenticated() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
