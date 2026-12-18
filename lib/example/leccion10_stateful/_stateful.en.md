# 10. Local state

[Español](_stateful.md) · [English](_stateful.en.md)

## Exactly what this file teaches

StatefulWidget, State, and setState.

## Step by step

1. Read the [source](_stateful.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion10_stateful/_stateful.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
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
      // setState changes data and requests rebuilding this part of the UI.
      FilledButton(
        key: const Key('increment'),
        onPressed: () => setState(() => count++),
        child: const Text('+1'),
      ),
    ],
  );
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
