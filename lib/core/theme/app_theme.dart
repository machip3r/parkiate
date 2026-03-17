import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

TextStyle _titleFont({
  required double size,
  FontWeight weight = FontWeight.w700,
  Color? color,
}) =>
    GoogleFonts.archivoBlack(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.05,
    );

TextStyle _bodyFont({
  required double size,
  FontWeight weight = FontWeight.w400,
  Color? color,
}) =>
    GoogleFonts.lexendDeca(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.25,
      letterSpacing: 0.1,
    );

abstract class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        primaryContainer: AppColors.primaryLight,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        outline: AppColors.outline,
        error: AppColors.error,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: AppColors.surface,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 2,
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
        titleTextStyle: _titleFont(size: 20, color: AppColors.onSurface),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: Colors.white,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: _bodyFont(size: 16, weight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceVariant,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: _bodyFont(
          size: 14,
          color: AppColors.onSurfaceVariant,
        ),
      ),
      textTheme: TextTheme(
        displayLarge:
            _titleFont(size: 32, color: AppColors.onSurface), // big hero
        headlineMedium:
            _titleFont(size: 22, color: AppColors.onSurface), // section headers
        titleLarge:
            _titleFont(size: 18, color: AppColors.onSurface), // card titles
        bodyLarge:
            _bodyFont(size: 16, color: AppColors.onSurface), // main body
        bodyMedium: _bodyFont(
          size: 14,
          color: AppColors.onSurfaceVariant,
        ),
        labelLarge: _bodyFont(
          size: 14,
          weight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
      ),
    );
  }

  static ThemeData get dark {
    const darkSurface = Color(0xFF111418);
    const darkSurfaceVariant = Color(0xFF181C20);
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        primary: AppColors.primaryLight,
        onPrimary: Colors.white,
        primaryContainer: AppColors.primary,
        surface: darkSurface,
        onSurface: Colors.white,
        outline: AppColors.outline,
        error: AppColors.error,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: darkSurface,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 2,
        backgroundColor: darkSurface,
        foregroundColor: Colors.white,
        titleTextStyle: _titleFont(size: 20, color: Colors.white),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: darkSurfaceVariant,
        selectedItemColor: AppColors.primaryLight,
        unselectedItemColor: AppColors.onSurfaceVariant,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        color: darkSurfaceVariant,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: _bodyFont(size: 16, weight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkSurfaceVariant,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryLight, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: _bodyFont(
          size: 14,
          color: AppColors.onSurfaceVariant,
        ),
      ),
      textTheme: TextTheme(
        displayLarge: _titleFont(size: 32, color: Colors.white),
        headlineMedium: _titleFont(size: 22, color: Colors.white),
        titleLarge: _titleFont(size: 18, color: Colors.white),
        bodyLarge: _bodyFont(size: 16, color: Colors.white),
        bodyMedium: _bodyFont(
          size: 14,
          color: AppColors.onSurfaceVariant,
        ),
        labelLarge: _bodyFont(
          size: 14,
          weight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }
}
