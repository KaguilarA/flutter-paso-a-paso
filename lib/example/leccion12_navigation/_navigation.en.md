# 12. Navigation

[Español](_navigation.md) · [English](_navigation.en.md)

## Exactly what this file teaches

Navigator, routes, push, and pop.

## Step by step

1. Read the [source](_navigation.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion12_navigation/_navigation.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '12. Navegación', child: NavigationDemo()));

class NavigationDemo extends StatelessWidget {
  const NavigationDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Navigator manages a stack of screens; going back removes the top route.
    return FilledButton(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const Scaffold(
              body: Center(child: Text('Second screen / Segunda pantalla')),
            ),
          ),
        );
      },
      child: const Text('Open screen / Abrir pantalla'),
    );
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
