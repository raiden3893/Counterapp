import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/counter/counter.dart';

/// Punto de entrada de la aplicación.
/// - Aplica el tema global (Material 3).
/// - Oculta el banner de debug.
/// - Define CounterPage como pantalla inicial.
void main() {
  runApp(const CounterApp());
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'counterapp',
      theme: AppTheme.light(),
      debugShowCheckedModeBanner: false,
      home: const CounterPage(),
    );
  }
}
