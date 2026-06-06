// lib/core/theme/app_theme.dart

import 'package:flutter/material.dart';
import 'theme.dart';

// Colores semánticos de acceso rápido para los widgets
class AppColors {
  AppColors._();

  static const Color primary       = Color(0xFF7C5CBF);
  static const Color primaryLight  = Color(0xFFB39DDB);
  static const Color primaryPastel = Color(0xFFEDE7F6);
  static const Color accent        = Color(0xFFCE93D8);

  static const Color surface       = Color(0xFFF3EEF8);
  static const Color cardColor     = Color(0xFFFFFFFF);
  static const Color scaffoldBg    = Color(0xFFF8F4FC);

  static const Color success       = Color(0xFF81C784);
  static const Color warning       = Color(0xFFFFCC80);
  static const Color error         = Color(0xFFEF9A9A);

  static const Color textPrimary   = Color(0xFF37265A);
  static const Color textSecondary = Color(0xFF7B6894);
  static const Color textHint      = Color(0xFFB0A0C8);
}

class AppTheme {
  AppTheme._();

  // Usa la tipografía del contexto o la del sistema como fallback
  static ThemeData light([TextTheme? textTheme]) {
    final base = MaterialTheme(
      textTheme ?? Typography.material2021().black,
    ).light();

    return base.copyWith(
      // ── AppBar ──────────────────────────────────────────────
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.scaffoldBg,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
          letterSpacing: 0.3,
        ),
      ),

      // ── ElevatedButton ──────────────────────────────────────
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.primaryLight,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
          elevation: 0,
        ),
      ),

      // ── OutlinedButton ──────────────────────────────────────
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // ── TextField ───────────────────────────────────────────
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primaryLight),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: AppColors.primaryLight,
            width: 1.2,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 2,
          ),
        ),
        hintStyle: const TextStyle(color: AppColors.textHint),
      ),

      // ── Card ────────────────────────────────────────────────
      cardTheme: CardThemeData(
        color: AppColors.cardColor,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(
            color: AppColors.primaryPastel,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}