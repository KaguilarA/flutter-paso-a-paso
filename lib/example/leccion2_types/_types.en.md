# 02. Dart types

[Español](_types.md) · [English](_types.en.md)

## Exactly what this file teaches

int, double, bool, and static types.

## Step by step

1. Read the [source](_types.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion2_types/_types.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '02. Tipos de Dart', child: TypesDemo()));

class TypesDemo extends StatelessWidget {
  const TypesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // var infers a type; dynamic disables some analysis and is unnecessary here.
    const int age = 30;
    const double price = 9.5;
    const bool active = true;
    return const Text('age=$age price=$price active=$active');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
