import 'package:flutter/material.dart';

import '../../../domain/models/safety_info.dart';
import '../../../domain/models/trail.dart';

class AppTheme {
  static const Color crimson = Color(0xFFB8292F);
  static const Color alpineSlate = Color(0xFF16263B);
  static const Color warmSand = Color(0xFFF6F3ED);
  static const Color glacierBlue = Color(0xFF1D6FA5);
  static const Color pineGreen = Color(0xFF1E7A55);
  static const Color saffron = Color(0xFFD97706);

  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: crimson,
      primary: crimson,
      secondary: alpineSlate,
      tertiary: glacierBlue,
      surface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: warmSand,
      appBarTheme: const AppBarTheme(
        backgroundColor: warmSand,
        foregroundColor: alpineSlate,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: alpineSlate,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: Colors.black.withValues(alpha: 0.06)),
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    );
  }

  static Color difficultyColor(TrailDifficulty difficulty) {
    return switch (difficulty) {
      TrailDifficulty.easy => pineGreen,
      TrailDifficulty.moderate => glacierBlue,
      TrailDifficulty.challenging => saffron,
      TrailDifficulty.strenuous => crimson,
    };
  }

  static Color seasonColor(SeasonRating rating) {
    return switch (rating) {
      SeasonRating.peak => pineGreen,
      SeasonRating.good => glacierBlue,
      SeasonRating.fair => saffron,
      SeasonRating.monsoon => crimson,
    };
  }
}
