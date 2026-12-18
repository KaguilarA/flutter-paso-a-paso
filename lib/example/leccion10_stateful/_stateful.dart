// ES: Estado local — _stateful.md
// EN: Local state — _stateful.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '10. Estado local', child: CounterDemo()));

class CounterDemo extends StatefulWidget {
  const CounterDemo({super.key});
  @override
  State<CounterDemo> createState() => _CounterDemoState();
}

class _CounterDemoState extends State<CounterDemo> {
  int count = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text('Count / Contador: $count'),
      // ES: setState cambia el dato y solicita reconstruir esta parte de la UI.
      // EN: setState changes data and requests rebuilding this part of the UI.
      FilledButton(
        key: const Key('increment'),
        onPressed: () => setState(() => count++),
        child: const Text('+1'),
      ),
    ],
  );
}
