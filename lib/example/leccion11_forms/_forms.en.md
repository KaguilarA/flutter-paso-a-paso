# 11. Forms and validation

[Español](_forms.md) · [English](_forms.en.md)

## Exactly what this file teaches

Form, GlobalKey, TextFormField, validator, and dispose.

## Step by step

1. Read the [source](_forms.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion11_forms/_forms.dart
```

TextEditingControllers belong to State: release them in dispose and then call super.dispose. GC does not replace that cleanup. `!` on form.currentState is used when pressing a button with the form mounted, not as input validation.

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Each file can start as an independent application.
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
    // GC does not replace releasing controllers and listeners we own.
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
```

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
