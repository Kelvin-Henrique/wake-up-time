class RegisterRequestDto {
  final String nome;
  final String sobrenome;
  final String email;
  final String senha;
  final String confirmarSenha;
  final String? whatsapp;
  final String? cpf;

  RegisterRequestDto({
    required this.nome,
    required this.sobrenome,
    required this.email,
    required this.senha,
    required this.confirmarSenha,
    this.whatsapp,
    this.cpf,
  });

  factory RegisterRequestDto.fromJson(Map<String, dynamic> json) {
    return RegisterRequestDto(
      nome: json['nome'] as String,
      sobrenome: json['sobrenome'] as String,
      email: json['email'] as String,
      senha: json['senha'] as String,
      confirmarSenha: json['confirmarSenha'] as String,
      whatsapp: json['whatsapp'] as String?,
      cpf: json['cpf'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'sobrenome': sobrenome,
      'email': email,
      'senha': senha,
      'confirmarSenha': confirmarSenha,
      if (whatsapp != null) 'whatsapp': whatsapp,
      if (cpf != null) 'cpf': cpf,
    };
  }
}
