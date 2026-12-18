# 09. Widgets inmutables

[Español](_stateless.md) · [English](_stateless.en.md)

## Qué enseña exactamente este archivo

StatelessWidget, constructor const, final y build.

## Paso a paso

1. Lee el [código fuente](_stateless.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion9_stateless/_stateless.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '09. Widgets inmutables', child: StatelessDemo()),
);

class StatelessDemo extends StatelessWidget {
  const StatelessDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Un widget describe configuración; build no debe usarse para efectos secundarios.
    return const Text('The widget describes the UI / El widget describe la UI');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
