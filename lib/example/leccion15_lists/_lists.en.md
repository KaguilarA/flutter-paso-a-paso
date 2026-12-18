# 15. Lists and keys

[Español](_lists.md) · [English](_lists.en.md)

## Exactly what this file teaches

ListView.builder, ValueKey, and item identity.

## Step by step

1. Read the [source](_lists.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion15_lists/_lists.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '15. Listas y claves', child: ListsDemo()));

class ListsDemo extends StatelessWidget {
  const ListsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    const topics = ['Dart', 'Flutter', 'SQL'];
    // shrinkWrap lets this small list size itself inside the lesson scroll view.
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: topics.length,
      itemBuilder: (_, index) =>
          ListTile(key: ValueKey(topics[index]), title: Text(topics[index])),
    );
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
