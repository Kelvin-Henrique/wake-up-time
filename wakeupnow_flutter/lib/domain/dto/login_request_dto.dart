class LoginRequestDto {
  final String email;
  final String senha;

  LoginRequestDto({
    required this.email,
    required this.senha,
  });

  factory LoginRequestDto.fromJson(Map<String, dynamic> json) {
    return LoginRequestDto(
      email: json['email'] as String,
      senha: json['senha'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'senha': senha,
    };
  }
}
