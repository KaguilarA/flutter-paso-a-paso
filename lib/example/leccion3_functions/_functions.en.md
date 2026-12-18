# 03. Functions

[Español](_functions.md) · [English](_functions.en.md)

## Exactly what this file teaches

Parameters, return values, local functions, and arrow expressions.

## Step by step

1. Read the [source](_functions.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion3_functions/_functions.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '03. Funciones', child: FunctionsDemo()));

class FunctionsDemo extends StatelessWidget {
  const FunctionsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // => returns an expression; int describes the result.
    int add(int left, int right) => left + right;
    return Text('2 + 3 = ${add(2, 3)}');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
