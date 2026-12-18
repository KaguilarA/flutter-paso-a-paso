# 04. Conditions and collections

[Español](_control_flow.md) · [English](_control_flow.en.md)

## Exactly what this file teaches

Collection if, for, and widget generation.

## Step by step

1. Read the [source](_control_flow.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion4_control_flow/_control_flow.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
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
    // Collection if/for build a widget list rather than an HTML string.
    const showTitle = true;
    return Column(
      children: [
        if (showTitle) const Text('Topics / Temas'),
        for (final number in [1, 2, 3]) Text('Lesson / Lección $number'),
      ],
    );
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
