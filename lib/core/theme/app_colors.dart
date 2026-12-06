import 'package:flutter/material.dart';

/// پالت رنگی سخن‌نگار
class AppColors {
  static const background = Color(0xFF09090F);
  static const surface = Color(0xFF151522);
  static const surfaceAlt = Color(0xFF201D30);
  static const primary = Color(0xFF8B5CF6);
  static const accent = Color(0xFFA78BFA);
  static const neonBlue = Color(0xFF38BDF8);
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFFA1A1AA);

  static const brandGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [accent, primary, neonBlue],
  );
}
