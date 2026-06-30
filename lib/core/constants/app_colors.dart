import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color(0xFF0F172A);
  static const Color backgroundDarker = Color(0xFF020617);
  static const Color primary = Color(0xFF38BDF8);
  static const Color secondary = Color(0xFF6366F1);
  static const Color accent = Color(0xFFA855F7);
  static const Color textPrimary = Color(0xFFF8FAFC);
  static const Color textSecondary = Color(0xFFCBD5E1);
  static const Color cardBackground = Color(0xFF1E293B);
  static const Color border = Color(0x1FFFFFFF);
  
  static const Gradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const Gradient backgroundGradient = LinearGradient(
    colors: [backgroundDarker, background],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
