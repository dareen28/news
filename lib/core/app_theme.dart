import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const primary = Color(0xFFE5432D); // Inbound News red/orange
  static const primaryDark = Color(0xFFC53420);
  static const background = Color(0xFFF6F6F8);
  static const surface = Colors.white;
  static const border = Color(0xFFEAEAEE);
  static const textPrimary = Color(0xFF1A1B25);
  static const textSecondary = Color(0xFF8A8D9F);
  static const chipInactive = Color(0xFFF0F0F3);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        surface: AppColors.surface,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.textPrimary,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: AppColors.textPrimary),
      ),
    );
  }
}
