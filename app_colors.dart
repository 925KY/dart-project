import 'package:flutter/material.dart';

import '../engine/strength_level.dart';

/// Colours used across the app.
class AppColors {
  AppColors._();

  static const Color background = Color(0xFF0F1218);
  static const Color panel = Color(0xFF181C25);
  static const Color panelBorder = Color(0xFF272D3A);
  static const Color textPrimary = Color(0xFFEDEFF4);
  static const Color textMuted = Color(0xFF9199A8);
  static const Color accent = Color(0xFFF2B33D);
  static const Color barOff = Color(0xFF2A303C);

  static const Color veryWeak = Color(0xFFE5534B);
  static const Color weak = Color(0xFFE9843B);
  static const Color fair = Color(0xFFE3B341);
  static const Color strong = Color(0xFF5CB87A);
  static const Color veryStrong = Color(0xFF2EC4B6);

  static Color forLevel(StrengthLevel level) {
    switch (level) {
      case StrengthLevel.none:
        return barOff;
      case StrengthLevel.veryWeak:
        return veryWeak;
      case StrengthLevel.weak:
        return weak;
      case StrengthLevel.fair:
        return fair;
      case StrengthLevel.strong:
        return strong;
      case StrengthLevel.veryStrong:
        return veryStrong;
    }
  }
}
