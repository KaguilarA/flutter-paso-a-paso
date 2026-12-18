// ES: Widgets inmutables — _stateless.md
// EN: Immutable widgets — _stateless.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '09. Widgets inmutables', child: StatelessDemo()),
);

class StatelessDemo extends StatelessWidget {
  const StatelessDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: Un widget describe configuración; build no debe usarse para efectos secundarios.
    // EN: A widget describes configuration; build should not be used for side effects.
    return const Text('The widget describes the UI / El widget describe la UI');
  }
}
