// ES: Null safety — _null_safety.md
// EN: Null safety — _null_safety.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '06. Null safety', child: NullSafetyDemo()),
);

class NullSafetyDemo extends StatelessWidget {
  const NullSafetyDemo({super.key});
  @override
  Widget build(BuildContext context) {
    const String? name = null;
    // ES: El acceso seguro devuelve null; ?? define el valor alternativo.
    // EN: Safe access returns null; ?? defines the fallback.
    final length = name?.length ?? 0;
    return Text('Length / Longitud: $length');
  }
}
