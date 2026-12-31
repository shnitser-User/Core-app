import 'package:flutter/material.dart';

/// Неонова тема та колірна палітра платформи SHNIT.
class ShnitTheme {
  ShnitTheme._();

  // Базова палітра SHNIT
  static const Color background = Color(0xFF0E0E12);
  static const Color surface = Color(0xFF171720);
  static const Color surfaceElevated = Color(0xFF1F1F2B);

  // Неонові акценти
  static const Color neonCyan = Color(0xFF00F0FF);
  static const Color neonCyanGlow = Color(0xFF26C6DA);
  static const Color neonPink = Color(0xFFFF2A85);
  static const Color neonGold = Color(0xFFFFD700);
  static const Color neonGoldSoft = Color(0xFFFFF3B0);

  // Текст та межі
  static const Color textPrimary = Color(0xFFF5F7FA);
  static const Color textSecondary = Color(0xFFA0A5B8);
  static const Color borderSubtle = Color(0xFF2B2D3C);

  /// Декорація неонового світіння для карток та контейнерів.
  static BoxDecoration neonCardDecoration({
    Color borderColor = neonCyan,
    double borderRadius = 16,
  }) {
    return BoxDecoration(
      color: surface,
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: borderColor.withValues(alpha: 0.45), width: 1.2),
      boxShadow: [
        BoxShadow(
          color: borderColor.withValues(alpha: 0.16),
          blurRadius: 16,
          spreadRadius: 1,
        ),
      ],
    );
  }

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      primary: neonCyan,
      onPrimary: background,
      secondary: neonPink,
      onSecondary: Colors.white,
      tertiary: neonGold,
      onTertiary: background,
      surface: surface,
      onSurface: textPrimary,
      error: Color(0xFFFF4D6D),
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: neonCyan,
          fontSize: 22,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.8,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: neonCyan.withValues(alpha: 0.28),
            width: 1,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surfaceElevated,
        labelStyle: const TextStyle(
          color: neonGold,
          fontWeight: FontWeight.w700,
        ),
        side: BorderSide(
          color: neonGold.withValues(alpha: 0.55),
          width: 1,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonCyan,
          foregroundColor: background,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: neonPink,
          side: BorderSide(color: neonPink.withValues(alpha: 0.8), width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceElevated,
        labelStyle: const TextStyle(color: textSecondary),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: neonCyan, width: 1.5),
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: neonCyan,
        unselectedItemColor: textSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.3,
        ),
        titleMedium: TextStyle(
          color: textPrimary,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(
          color: textSecondary,
        ),
      ),
    );
  }
}
