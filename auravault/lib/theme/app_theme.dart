import 'package:flutter/material.dart';

ThemeData buildTheme(Brightness brightness, TextTheme Function([TextTheme?]) font) {
  const primary = Color(0xFF5B8DEF);
  const success = Color(0xFF75E0A3);
  const error = Color(0xFFFF6B6B);

  final baseColorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: brightness,
  );

  final colorScheme = baseColorScheme.copyWith(
    primary: primary,
    secondary: success,
    error: error,
  );

  final textTheme = font();

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      elevation: 0,
    ),
    cardTheme: const CardThemeData(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(24)),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8)),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: Colors.white,
    ),
  );
}


