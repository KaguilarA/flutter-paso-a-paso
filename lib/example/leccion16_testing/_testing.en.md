# 16. Widget tests

[Español](_testing.md) · [English](_testing.en.md)

## Exactly what this file teaches

pumpWidget, find, tap, pump, and expectations.

## Step by step

1. Read the [source](_testing.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion16_testing/_testing.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '16. Pruebas de widgets', child: TestingDemo()),
);

class TestingDemo extends StatelessWidget {
  const TestingDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // This button lets tests check a visible interaction without network access.
    return FilledButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Test passed / Prueba correcta')),
        );
      },
      child: const Text('Show notice / Mostrar aviso'),
    );
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
