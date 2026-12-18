// ES: Listas y mapas — _collections.md
// EN: Lists and maps — _collections.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '05. Listas y mapas', child: CollectionsDemo()),
);

class CollectionsDemo extends StatelessWidget {
  const CollectionsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final topics = <String>['Dart', 'Flutter'];
    final counts = <String, int>{'Flutter': 1};
    // ES: ?? proporciona un valor cuando no existe la clave.
    // EN: ?? supplies a value when the key is absent.
    return Text('${topics.join(', ')}; SQL=${counts['SQL'] ?? 0}');
  }
}
