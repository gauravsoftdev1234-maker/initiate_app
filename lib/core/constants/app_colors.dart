import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFFF4B6E);
  static const Color secondary = Color(0xFF4B6CFF);
  static const Color accent = Color(0xFFFFB74B);

  static const Color background = Color(0xFF0F0F1E);
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceLight = Color(0xFF24243E);

  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFA0A0B0);
  static const Color textDisabled = Color(0xFF606070);

  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);


  // Gradients (Indian Fusion)
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
  );

  static const Gradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF8A00), Color(0xFFFFB74D)],
  );

  static const Gradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0A0A1A),
      Color(0xFF1A1A2E),
      Color(0xFF2D2D44),
    ],
  );

  static const Gradient cardGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.transparent,
      Color(0xFF1A1A2E),
      Color(0xFF2D2D44),
    ],
  );

  // Indian Festival Colors
  static const Color diwaliGold = Color(0xFFFFD700);
  static const Color holiPink = Color(0xFFFF4081);
  static const Color holiGreen = Color(0xFF4CAF50);
  static const Color holiBlue = Color(0xFF2196F3);
}

class AppColorss {
  static const primary = Color(0xFFE91E63);
  static const textPrimary = Color(0xFF1C1C1C);
  static const textSecondary = Color(0xFF8A8A8A);
}
