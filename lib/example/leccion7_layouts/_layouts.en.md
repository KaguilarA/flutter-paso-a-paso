# 07. Layouts and constraints

[Español](_layouts.md) · [English](_layouts.en.md)

## Exactly what this file teaches

Row, Column, Expanded, Padding, and parent constraints.

## Step by step

1. Read the [source](_layouts.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion7_layouts/_layouts.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '07. Layouts y constraints', child: LayoutsDemo()),
);

class LayoutsDemo extends StatelessWidget {
  const LayoutsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Expanded divides horizontal space; the parent defines available constraints.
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
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
