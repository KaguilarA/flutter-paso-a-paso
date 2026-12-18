// ES: Navegación — _navigation.md
// EN: Navigation — _navigation.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '12. Navegación', child: NavigationDemo()));

class NavigationDemo extends StatelessWidget {
  const NavigationDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // ES: El Navigator administra una pila de pantallas; volver elimina la ruta superior.
    // EN: Navigator manages a stack of screens; going back removes the top route.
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
