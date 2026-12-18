// ES: Condiciones y colecciones — _control_flow.md
// EN: Conditions and collections — _control_flow.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(
    title: '04. Condiciones y colecciones',
    child: ControlFlowDemo(),
  ),
);

class ControlFlowDemo extends StatelessWidget {
  const ControlFlowDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: Collection if/for construyen una lista de widgets, no una cadena HTML.
    // EN: Collection if/for build a widget list rather than an HTML string.
    const showTitle = true;
    return Column(
      children: [
        if (showTitle) const Text('Topics / Temas'),
        for (final number in [1, 2, 3]) Text('Lesson / Lección $number'),
      ],
    );
  }
}
