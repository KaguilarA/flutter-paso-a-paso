# 09. Immutable widgets

[Español](_stateless.md) · [English](_stateless.en.md)

## Exactly what this file teaches

StatelessWidget, const constructors, final, and build.

## Step by step

1. Read the [source](_stateless.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion9_stateless/_stateless.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '09. Widgets inmutables', child: StatelessDemo()),
);

class StatelessDemo extends StatelessWidget {
  const StatelessDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // A widget describes configuration; build should not be used for side effects.
    return const Text('The widget describes the UI / El widget describe la UI');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
