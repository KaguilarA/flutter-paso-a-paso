# 13. Models and data

[Español](_models.md) · [English](_models.en.md)

## Exactly what this file teaches

Immutable class, constructor, and separating UI.

## Step by step

1. Read the [source](_models.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion13_models/_models.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '13. Modelos y datos', child: ModelsDemo()),
);

class ModelsDemo extends StatelessWidget {
  const ModelsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // The model is pure Dart; it does not need to inherit Widget.
    const task = TaskItem('Learn Flutter');
    return Text('${task.title}: ${task.completed}');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
