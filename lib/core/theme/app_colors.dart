import 'package:flutter/material.dart';

class AppColors {

  AppColors._();

  // 🌤 Primary theme colors
  static const Color primary = Color(0xFF4A90E2);
  static const Color secondary = Color(0xFF50E3C2);

  // 🌌 Backgrounds
  static const Color background = Color(0xFFF5F7FA);
  static const Color cardBackground = Colors.white;

  // 🖋 Text colors
  static const Color textPrimary = Color(0xFF2D3436);
  static const Color textSecondary = Color(0xFF636E72);

  // ⚠ Status colors
  static const Color error = Color(0xFFE74C3C);
  static const Color success = Color(0xFF2ECC71);

  // ☁ Weather accents
  static const Color cold = Color(0xFF74B9FF);
  static const Color hot = Color(0xFFFF7675);
}

// Private constructor utility / constants classes mein is liye use hota hai taake unka object accidentally create na ho aur class ka intent clear rahe.