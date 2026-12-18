// ES: Funciones — _functions.md
// EN: Functions — _functions.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '03. Funciones', child: FunctionsDemo()));

class FunctionsDemo extends StatelessWidget {
  const FunctionsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: => devuelve una expresión; el tipo int describe el resultado.
    // EN: => returns an expression; int describes the result.
    int add(int left, int right) => left + right;
    return Text('2 + 3 = ${add(2, 3)}');
  }
}
