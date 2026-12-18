// ES: OOP y composición — _oop.md
// EN: OOP and composition — _oop.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '18. OOP y composición', child: OopDemo()));

class OopDemo extends StatelessWidget {
  const OopDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: El servicio recibe un contrato; el widget solo presenta el resultado.
    // EN: The service receives a contract; the widget only presents the result.
    final task = MutableTask('Learn OOP');
    final service = TaskService(ConsoleNotifier());
    return Text(service.complete(task));
  }
}
