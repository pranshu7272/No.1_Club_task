import 'package:flutter/material.dart';

abstract final class AppColors {
  static const primary = Color(0xFF2457D6);
  static const background = Color(0xFFF1F2F4);
  static const text = Color(0xFF1B1D23);
  static const muted = Color(0xFF6B7080);
  static const rating = Color(0xFF1E8E4A);
}

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: Colors.white,
      titleTextStyle: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
    ),
  );
}
