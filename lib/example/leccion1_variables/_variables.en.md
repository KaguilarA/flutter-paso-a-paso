# 01. Variables in Dart

[Español](_variables.md) · [English](_variables.en.md)

## Exactly what this file teaches

var, final, and const inside a widget.

## Step by step

1. Read the [source](_variables.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion1_variables/_variables.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '01. Variables en Dart', child: VariablesDemo()),
);

class VariablesDemo extends StatelessWidget {
  const VariablesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // final prevents reassignment; const represents a compile-time constant.
    final language = 'Dart';
    var count = 1;
    count += 1;
    return Text('$language count=$count');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
