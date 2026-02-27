class UserModel {
  final int id;
  final String nome;
  final String sobrenome;
  final String email;
  final String? whatsapp;
  final String? cpf;
  final bool ativo;
  final String criadoEm;

  UserModel({
    required this.id,
    required this.nome,
    required this.sobrenome,
    required this.email,
    this.whatsapp,
    this.cpf,
    required this.ativo,
    required this.criadoEm,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      nome: json['nome'] as String,
      sobrenome: json['sobrenome'] as String,
      email: json['email'] as String,
      whatsapp: json['whatsapp'] as String?,
      cpf: json['cpf'] as String?,
      ativo: json['ativo'] as bool,
      criadoEm: json['criadoEm'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nome': nome,
      'sobrenome': sobrenome,
      'email': email,
      'whatsapp': whatsapp,
      'cpf': cpf,
      'ativo': ativo,
      'criadoEm': criadoEm,
    };
  }

  String get nomeCompleto => '$nome $sobrenome';
}
