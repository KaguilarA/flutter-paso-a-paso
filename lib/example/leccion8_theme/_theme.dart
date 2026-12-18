// ES: Tema y estilos — _theme.md
// EN: Theme and styles — _theme.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '08. Tema y estilos', child: ThemeDemo()));

class ThemeDemo extends StatelessWidget {
  const ThemeDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: Leemos el tema del contexto en vez de repetir colores por toda la aplicación.
    // EN: Read the theme from context rather than repeating colors throughout the app.
    final theme = Theme.of(context);
    return Text(
      'Learning Flutter',
      style: theme.textTheme.headlineSmall?.copyWith(
        color: theme.colorScheme.primary,
      ),
    );
  }
}
