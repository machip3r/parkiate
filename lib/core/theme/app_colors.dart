import 'package:flutter/material.dart';

/// PARKIATE brand and semantic colors.
abstract class AppColors {
  // Brand (from palette: #108653, #28A56D, #C2D65C, #F1F3F0)
  static const Color primary = Color(0xFF108653); // deep green
  static const Color primaryDark = Color(0xFF0B5E3A);
  static const Color primaryLight = Color(0xFF28A56D); // mid green
  static const Color accent = Color(0xFFC2D65C); // lime accent

  // Map marker availability
  static const Color spotMany = Color(0xFF28A56D); // plenty
  static const Color spotFew = Color(0xFFC2D65C); // limited
  static const Color spotFull = Color(0xFFEF4444);

  // Neutrals / surfaces
  static const Color surface = Color(0xFFF1F3F0); // light gray-green
  static const Color surfaceVariant = Color(0xFFE3E7DD);
  static const Color onSurface = Color(0xFF10211A);
  static const Color onSurfaceVariant = Color(0xFF5A6B62);
  static const Color outline = Color(0xFFD0D6CC);

  // Status
  static const Color success = Color(0xFF28A56D);
  static const Color warning = Color(0xFFC2D65C);
  static const Color error = Color(0xFFEF4444);
  static const Color info = Color(0xFF108653);
}
