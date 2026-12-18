import 'package:material_ui/material_ui.dart';

import 'lesson_registry.dart';
import 'lesson_shell.dart';

void main() => runApp(const LearningApp());

class LearningApp extends StatelessWidget {
  const LearningApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF136B61)),
    ),
    home: Builder(
      builder: (context) => Scaffold(
        appBar: AppBar(title: const Text('Flutter paso a paso')),
        body: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Aprender, probar y explicar / Learn, test, and explain',
              ),
            ),
            for (final lesson in lessons)
              ListTile(
                title: Text(lesson.title),
                trailing: const Icon(Icons.arrow_forward),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => LessonPage(
                      title: lesson.title,
                      child: lesson.builder(context),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
