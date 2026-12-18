// ES: Listas y claves — _lists.md
// EN: Lists and keys — _lists.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() =>
    runApp(const LessonShell(title: '15. Listas y claves', child: ListsDemo()));

class ListsDemo extends StatelessWidget {
  const ListsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    const topics = ['Dart', 'Flutter', 'SQL'];
    // ES: shrinkWrap permite que esta lista pequeña se mida dentro del scroll de la lección.
    // EN: shrinkWrap lets this small list size itself inside the lesson scroll view.
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: topics.length,
      itemBuilder: (_, index) =>
          ListTile(key: ValueKey(topics[index]), title: Text(topics[index])),
    );
  }
}
