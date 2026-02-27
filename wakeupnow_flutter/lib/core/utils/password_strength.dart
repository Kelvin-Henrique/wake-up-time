class PasswordStrengthChecker {
  static PasswordStrength check(String password) {
    if (password.isEmpty) {
      return PasswordStrength(score: 0, label: '', color: '#000000');
    }

    final hasLength = password.length >= 8;
    final hasUpper = password.contains(RegExp(r'[A-Z]'));
    final hasNumber = password.contains(RegExp(r'\d'));
    final hasSpecial = password.contains(RegExp(r'[^a-zA-Z0-9]'));

    final score = [hasLength, hasUpper, hasNumber, hasSpecial]
        .where((x) => x)
        .length;

    if (score <= 1) {
      return PasswordStrength(score: 25, label: 'Fraca', color: '#EF4444');
    } else if (score <= 3) {
      return PasswordStrength(score: 65, label: 'Média', color: '#F59E0B');
    } else {
      return PasswordStrength(score: 100, label: 'Forte', color: '#10B981');
    }
  }
}

class PasswordStrength {
  final int score;
  final String label;
  final String color;

  PasswordStrength({
    required this.score,
    required this.label,
    required this.color,
  });
}
