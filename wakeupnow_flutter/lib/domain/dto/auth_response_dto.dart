import '../models/user_model.dart';

class AuthResponseDto {
  final String token;
  final UserModel user;
  final String expiracao;

  AuthResponseDto({
    required this.token,
    required this.user,
    required this.expiracao,
  });

  factory AuthResponseDto.fromJson(Map<String, dynamic> json) {
    return AuthResponseDto(
      token: json['token'] as String,
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      expiracao: json['expiracao'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'user': user.toJson(),
      'expiracao': expiracao,
    };
  }
}
