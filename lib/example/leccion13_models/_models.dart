// ES: Modelos y datos — _models.md
// EN: Models and data — _models.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '13. Modelos y datos', child: ModelsDemo()),
);

class ModelsDemo extends StatelessWidget {
  const ModelsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: El modelo es Dart puro; no necesita heredar de Widget.
    // EN: The model is pure Dart; it does not need to inherit Widget.
    const task = TaskItem('Learn Flutter');
    return Text('${task.title}: ${task.completed}');
  }
}
