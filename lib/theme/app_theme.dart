import 'package:flutter/material.dart';

/// Paleta plana: colores sólidos, sin degradados ni sombras.
class AppColores {
  static const primario = Color(0xFF4C5FD5);
  static const fondo = Color(0xFFF5F6FA);
  static const superficie = Colors.white;
  static const borde = Color(0xFFE2E5EE);
  static const texto = Color(0xFF1D2133);
  static const textoSuave = Color(0xFF7A8095);
  static const error = Color(0xFFD64545);
}

ThemeData construirTema() {
  final esquema = ColorScheme.fromSeed(
    seedColor: AppColores.primario,
    primary: AppColores.primario,
    surface: AppColores.fondo,
    error: AppColores.error,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: esquema,
    scaffoldBackgroundColor: AppColores.fondo,
    shadowColor: Colors.transparent,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColores.fondo,
      foregroundColor: AppColores.texto,
      elevation: 0,
      scrolledUnderElevation: 0,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: TextStyle(
        color: AppColores.texto,
        fontSize: 20,
        fontWeight: FontWeight.w700,
      ),
    ),
    cardTheme: CardThemeData(
      color: AppColores.superficie,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColores.borde),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColores.primario,
      foregroundColor: Colors.white,
      elevation: 0,
      focusElevation: 0,
      hoverElevation: 0,
      highlightElevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: AppColores.primario,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColores.primario,
        side: const BorderSide(color: AppColores.borde),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    iconTheme: const IconThemeData(color: AppColores.textoSuave),
    textTheme: const TextTheme(
      bodyMedium: TextStyle(color: AppColores.texto),
      bodySmall: TextStyle(color: AppColores.textoSuave),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColores.primario,
    ),
    dividerTheme: const DividerThemeData(
      color: AppColores.borde,
      thickness: 1,
      space: 1,
    ),
  );
}
