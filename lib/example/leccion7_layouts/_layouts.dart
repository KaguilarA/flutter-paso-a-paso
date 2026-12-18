// ES: Layouts y constraints — _layouts.md
// EN: Layouts and constraints — _layouts.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '07. Layouts y constraints', child: LayoutsDemo()),
);

class LayoutsDemo extends StatelessWidget {
  const LayoutsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: Expanded reparte el espacio horizontal; el padre establece los límites disponibles.
    // EN: Expanded divides horizontal space; the parent defines available constraints.
    return const Row(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('Left / Izquierda'),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('Right / Derecha'),
          ),
        ),
      ],
    );
  }
}
