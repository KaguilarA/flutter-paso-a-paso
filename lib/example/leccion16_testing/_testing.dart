// ES: Pruebas de widgets — _testing.md
// EN: Widget tests — _testing.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '16. Pruebas de widgets', child: TestingDemo()),
);

class TestingDemo extends StatelessWidget {
  const TestingDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: El botón permite probar una interacción visible sin depender de la red.
    // EN: This button lets tests check a visible interaction without network access.
    return FilledButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Test passed / Prueba correcta')),
        );
      },
      child: const Text('Show notice / Mostrar aviso'),
    );
  }
}
