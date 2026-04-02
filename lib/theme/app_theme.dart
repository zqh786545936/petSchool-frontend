import 'package:flutter/material.dart';

class AppColors {
  static const Color primaryOrange = Color(0xFFFF8C42);
  static const Color secondaryBlue = Color(0xFF3B82F6);
  static const Color backgroundLight = Color(0xFFFFF9E8);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color successGreen = Color(0xFF6B8E23);
  static const Color errorRed = Color(0xFFFF6B6B);
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textHint = Color(0xFF999999);
  static const Color progressBg = Color(0xFFE0E0E0);
  static const Color tabBg = Color(0xFFF0F0F0);
  static const Color yellowCardBg = Color(0xFFFFF5D1);
}

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
        primaryColor: AppColors.primaryOrange,
        scaffoldBackgroundColor: AppColors.backgroundLight,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundLight,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: AppColors.textPrimary),
          titleTextStyle: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: AppColors.textPrimary),
          bodyMedium: TextStyle(color: AppColors.textSecondary),
        ),
      );
}
