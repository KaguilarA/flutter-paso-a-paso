# 06. Null safety

[Español](_null_safety.md) · [English](_null_safety.en.md)

## Exactly what this file teaches

String?, ?., and ??; avoid ! without a guarantee.

## Step by step

1. Read the [source](_null_safety.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion6_null_safety/_null_safety.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '06. Null safety', child: NullSafetyDemo()),
);

class NullSafetyDemo extends StatelessWidget {
  const NullSafetyDemo({super.key});
  @override
  Widget build(BuildContext context) {
    const String? name = null;
    // Safe access returns null; ?? defines the fallback.
    final length = name?.length ?? 0;
    return Text('Length / Longitud: $length');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
