# 08. Theme and styles

[Español](_theme.md) · [English](_theme.en.md)

## Exactly what this file teaches

Theme.of, ColorScheme, and reusable styles.

## Step by step

1. Read the [source](_theme.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion8_theme/_theme.dart
```

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '08. Tema y estilos', child: ThemeDemo()));

class ThemeDemo extends StatelessWidget {
  const ThemeDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Read the theme from context rather than repeating colors throughout the app.
    final theme = Theme.of(context);
    return Text(
      'Learning Flutter',
      style: theme.textTheme.headlineSmall?.copyWith(
        color: theme.colorScheme.primary,
      ),
    );
  }
}
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
