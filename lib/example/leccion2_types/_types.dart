// ES: Tipos de Dart — _types.md
// EN: Dart types — _types.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '02. Tipos de Dart', child: TypesDemo()));

class TypesDemo extends StatelessWidget {
  const TypesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: var infiere un tipo; dynamic desactiva parte del análisis y no es necesario aquí.
    // EN: var infers a type; dynamic disables some analysis and is unnecessary here.
    const int age = 30;
    const double price = 9.5;
    const bool active = true;
    return const Text('age=$age price=$price active=$active');
  }
}
