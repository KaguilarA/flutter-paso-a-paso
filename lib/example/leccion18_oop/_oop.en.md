# 18. OOP and composition

[Español](_oop.md) · [English](_oop.en.md)

## Exactly what this file teaches

Classes, implicit interfaces, injection, and widget composition.

## Step by step

1. Read the [source](_oop.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion18_oop/_oop.dart
```

Dart supports classes and single inheritance; implements adopts a contract without inheriting its implementation. Here the service receives Notifier and holds a collaborator: composition. UI also composes widgets rather than building deep hierarchies. Identifiers beginning with _ are library-private, not class-private. The [model](../../models/task.dart) does not import Flutter and its contracts can be tested without a screen.

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

// Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '18. OOP y composición', child: OopDemo()));

class OopDemo extends StatelessWidget {
  const OopDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // The service receives a contract; the widget only presents the result.
    final task = MutableTask('Learn OOP');
    final service = TaskService(ConsoleNotifier());
    return Text(service.complete(task));
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
