# 05. Lists and maps

[Español](_collections.md) · [English](_collections.en.md)

## Exactly what this file teaches

List, Map, methods, and keyed access.

## Step by step

1. Read the [source](_collections.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion5_collections/_collections.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '05. Listas y mapas', child: CollectionsDemo()),
);

class CollectionsDemo extends StatelessWidget {
  const CollectionsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final topics = <String>['Dart', 'Flutter'];
    final counts = <String, int>{'Flutter': 1};
    // ?? supplies a value when the key is absent.
    return Text('${topics.join(', ')}; SQL=${counts['SQL'] ?? 0}');
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
