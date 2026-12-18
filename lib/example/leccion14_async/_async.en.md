# 14. Future and asynchronous UI

[Español](_async.md) · [English](_async.en.md)

## Exactly what this file teaches

FutureBuilder, loading states, and avoiding work creation in build.

## Step by step

1. Read the [source](_async.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion14_async/_async.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '14. Future y UI asíncrona', child: AsyncDemo()),
);

class AsyncDemo extends StatefulWidget {
  const AsyncDemo({super.key});
  @override
  State<AsyncDemo> createState() => _AsyncDemoState();
}

class _AsyncDemoState extends State<AsyncDemo> {
  // Keep the Future: rebuilding the widget should not start another request.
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
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
