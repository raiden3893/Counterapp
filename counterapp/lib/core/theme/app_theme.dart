import 'package:flutter/material.dart';

/// AppTheme concentra la configuración visual global.
/// Mantenerlo en `core` permite reutilizarlo en todas las features.
class AppTheme {
  const AppTheme._(); // Evita instanciación

  /// Retorna el ThemeData principal de la app.
  /// - useMaterial3: habilita componentes y tokens de MD3.
  /// - colorSchemeSeed: genera una paleta derivada de un color semilla.
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      // Puedes ajustar el color semilla a tu marca.
      colorSchemeSeed: const Color(0xFF6750A4),
    );
  }
}
