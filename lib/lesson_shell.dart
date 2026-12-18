import 'package:material_ui/material_ui.dart';

// ES: La carcasa se comparte; cada lección aporta solo su contenido.
// EN: The shell is shared; each lesson provides only its content.
class LessonShell extends StatelessWidget {
  const LessonShell({super.key, required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF136B61)),
    ),
    home: LessonPage(title: title, child: child),
  );
}

class LessonPage extends StatelessWidget {
  const LessonPage({super.key, required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: SingleChildScrollView(
          child: Padding(padding: const EdgeInsets.all(24), child: child),
        ),
      ),
    ),
  );
}
