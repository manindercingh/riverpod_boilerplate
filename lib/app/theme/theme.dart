import 'package:flutter/material.dart';
import 'package:boilerplate_riverpod/app/constants/app_constants.dart';
import 'package:boilerplate_riverpod/app/theme/app_colors.dart';

class AppTheme {
  final ThemeData primaryTheme = ThemeData(
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.primary,
    ),
    textTheme: const TextTheme(
      displaySmall: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w400,
        fontSize: 12,
      ),
      bodySmall: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w400,
        fontSize: 14,
      ),
      bodyMedium: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w400,
        fontSize: 16,
      ),
      bodyLarge: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
      displayLarge: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w400,
        fontSize: 20,
      ),
      headlineSmall: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: 22,
      ),
      headlineMedium: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: 24,
      ),
      headlineLarge: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w600,
        fontSize: 26,
      ),
    ),
    fontFamily: AppConstants.fontFamily,
    scaffoldBackgroundColor: Colors.white,
    colorScheme: const ColorScheme.light(primary: AppColors.black),
  );

  getTheme() {
    return primaryTheme;
  }
}
