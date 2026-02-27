class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'E-mail é obrigatório';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'E-mail inválido';
    }

    return null;
  }

  static String? required(String? value, [String field = 'Campo']) {
    if (value == null || value.isEmpty) {
      return '$field é obrigatório';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Senha é obrigatória';
    }

    if (value.length < 8) {
      return 'Senha deve ter no mínimo 8 caracteres';
    }

    return null;
  }

  static String? cpf(String? value) {
    if (value == null || value.isEmpty) {
      return null; // CPF é opcional
    }

    final cleaned = value.replaceAll(RegExp(r'\D'), '');

    if (cleaned.length != 11) {
      return 'CPF inválido';
    }

    // Validação simples (pode ser melhorada)
    if (RegExp(r'^(\d)\1{10}$').hasMatch(cleaned)) {
      return 'CPF inválido';
    }

    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Telefone é opcional
    }

    final cleaned = value.replaceAll(RegExp(r'\D'), '');

    if (cleaned.length < 10 || cleaned.length > 11) {
      return 'Telefone inválido';
    }

    return null;
  }
}
