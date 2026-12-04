import 'package:flutter/material.dart';

/// Una paleta de papel, tinta y lacre para el cuaderno del personaje.
class AppColors {
  static const paper = Color(0xFFEDE3CE);
  static const page = Color(0xFFF7F0E2);
  static const ink = Color(0xFF292F29);
  static const muted = Color(0xFF716A5D);
  static const forest = Color(0xFF365344);
  static const oxblood = Color(0xFF8E4438);
  static const brass = Color(0xFFAD8243);
  static const panel = Color(0xFFFBF6EA);
  static const rule = Color(0xFFD2C4A8);
  static const selected = Color(0xFFE4E8D8);
}

/// Tema editorial: colores de tinta, bordes finos y tipografía con serifa.
ThemeData buildTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.forest,
    surface: AppColors.panel,
  );

  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.paper,
    colorScheme: scheme.copyWith(
      primary: AppColors.forest,
      secondary: AppColors.oxblood,
      surface: AppColors.panel,
      onSurface: AppColors.ink,
    ),
    fontFamily: 'serif',
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.ink, height: 1.35),
      bodyMedium: TextStyle(color: AppColors.ink, height: 1.35),
      bodySmall: TextStyle(color: AppColors.muted, height: 1.3),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.panel,
      contentPadding: const EdgeInsets.fromLTRB(14, 15, 14, 15),
      labelStyle: const TextStyle(color: AppColors.forest),
      hintStyle: const TextStyle(color: AppColors.muted),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: AppColors.rule),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: AppColors.rule),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(6),
        borderSide: const BorderSide(color: AppColors.oxblood, width: 1.5),
      ),
    ),
    sliderTheme: const SliderThemeData(
      activeTrackColor: AppColors.forest,
      inactiveTrackColor: AppColors.rule,
      thumbColor: AppColors.oxblood,
      overlayColor: Color(0x268E4438),
      trackHeight: 3,
    ),
    checkboxTheme: CheckboxThemeData(
      side: const BorderSide(color: AppColors.rule, width: 1.4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(3)),
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.forest
            : AppColors.panel;
      }),
    ),
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.selected)
            ? AppColors.oxblood
            : AppColors.muted;
      }),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: AppColors.ink,
      contentTextStyle: const TextStyle(color: AppColors.page),
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    ),
  );
}
