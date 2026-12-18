// ES: Formularios y validación — _forms.md
// EN: Forms and validation — _forms.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
void main() => runApp(
  const LessonShell(title: '11. Formularios y validación', child: FormDemo()),
);

class FormDemo extends StatefulWidget {
  const FormDemo({super.key});
  @override
  State<FormDemo> createState() => _FormDemoState();
}

class _FormDemoState extends State<FormDemo> {
  final form = GlobalKey<FormState>();
  final controller = TextEditingController();
  String result = '';
  @override
  void dispose() {
    // ES: El GC no sustituye liberar controladores y listeners que poseemos.
    // EN: GC does not replace releasing controllers and listeners we own.
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: Column(
      children: [
        TextFormField(
          key: const Key('title_input'),
          controller: controller,
          decoration: const InputDecoration(labelText: 'Title / Título'),
          validator: (value) => value == null || value.trim().isEmpty
              ? 'Required / Obligatorio'
              : null,
        ),
        FilledButton(
          key: const Key('save_title'),
          onPressed: () {
            if (form.currentState!.validate())
              setState(() => result = controller.text.trim());
          },
          child: const Text('Save / Guardar'),
        ),
        Text(result),
      ],
    ),
  );
}
