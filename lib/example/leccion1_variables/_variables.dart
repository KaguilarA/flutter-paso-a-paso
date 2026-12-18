// ES: Variables en Dart — _variables.md
// EN: Variables in Dart — _variables.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '01. Variables en Dart', child: VariablesDemo()),
);

class VariablesDemo extends StatelessWidget {
  const VariablesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: final evita reasignar; const representa un valor constante en compilación.
    // EN: final prevents reassignment; const represents a compile-time constant.
    final language = 'Dart';
    var count = 1;
    count += 1;
    return Text('$language count=$count');
  }
}
