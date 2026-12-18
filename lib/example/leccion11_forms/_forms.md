# 11. Formularios y validación

[Español](_forms.md) · [English](_forms.en.md)

## Qué enseña exactamente este archivo

Form, GlobalKey, TextFormField, validator y dispose.

## Paso a paso

1. Lee el [código fuente](_forms.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion11_forms/_forms.dart
```

Los TextEditingController pertenecen al State: se liberan en dispose y después se llama a super.dispose. El GC no sustituye esa limpieza. `!` sobre form.currentState se usa cuando el botón se pulsa con el formulario montado, no como validación de entrada.

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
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
    // El GC no sustituye liberar controladores y listeners que poseemos.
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

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
