import 'package:flutter/material.dart';

class AppTheme {
  // Colors - Prata/Cinza como no frontend
  static const Color bgPage = Color(0xFF0D0E12);
  static const Color bgSurface = Color(0xFF16171D);
  static const Color silverLight = Color(0xFFC8C8C8);
  static const Color silverDark = Color(0xFFA0A8B0);
  static const Color textPrimary = Color(0xFFE4E5E7);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color border = Color(0xFF2A2C35);
  static const Color borderBright = Color(0xFF3A3C45);
  static const Color accent = Color(0xFFC8C8C8);

  // Gradients
  static const LinearGradient silverGradient = LinearGradient(
    colors: [Color(0xFFC8C8C8), Color(0xFFA0A8B0)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Shadows
  static List<BoxShadow> shadowLg = [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 20,
      spreadRadius: 5,
      offset: const Offset(0, 10),
    ),
  ];

  // Border Radius
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;

  // Spacing
  static const double spacingXs = 4.0;
  static const double spacingSm = 8.0;
  static const double spacingMd = 16.0;
  static const double spacingLg = 24.0;
  static const double spacingXl = 32.0;
  static const double spacing2xl = 48.0;
}
