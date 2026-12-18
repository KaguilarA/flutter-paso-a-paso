// ES: Future y UI asíncrona — _async.md
// EN: Future and asynchronous UI — _async.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '14. Future y UI asíncrona', child: AsyncDemo()),
);

class AsyncDemo extends StatefulWidget {
  const AsyncDemo({super.key});
  @override
  State<AsyncDemo> createState() => _AsyncDemoState();
}

class _AsyncDemoState extends State<AsyncDemo> {
  // ES: Conservamos el Future: reconstruir el widget no debe iniciar otra petición.
  // EN: Keep the Future: rebuilding the widget should not start another request.
  late final Future<int> answer;
  @override
  void initState() {
    super.initState();
    answer = Future<int>.value(42);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<int>(
    future: answer,
    builder: (_, snapshot) {
      if (snapshot.hasError) return const Text('Error');
      if (!snapshot.hasData) return const CircularProgressIndicator();
      return Text('Answer / Respuesta: ${snapshot.data}');
    },
  );
}
