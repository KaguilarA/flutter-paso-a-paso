# 16. Pruebas de widgets

[Español](_testing.md) · [English](_testing.en.md)

## Qué enseña exactamente este archivo

pumpWidget, find, tap, pump y expectativas.

## Paso a paso

1. Lee el [código fuente](_testing.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion16_testing/_testing.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '16. Pruebas de widgets', child: TestingDemo()),
);

class TestingDemo extends StatelessWidget {
  const TestingDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // El botón permite probar una interacción visible sin depender de la red.
    return FilledButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Test passed / Prueba correcta')),
        );
      },
      child: const Text('Show notice / Mostrar aviso'),
    );
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
