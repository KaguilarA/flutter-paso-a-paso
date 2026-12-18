# 04. Condiciones y colecciones

[Español](_control_flow.md) · [English](_control_flow.en.md)

## Qué enseña exactamente este archivo

if de colección, for y expansión de widgets.

## Paso a paso

1. Lee el [código fuente](_control_flow.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion4_control_flow/_control_flow.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(
    title: '04. Condiciones y colecciones',
    child: ControlFlowDemo(),
  ),
);

class ControlFlowDemo extends StatelessWidget {
  const ControlFlowDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Collection if/for construyen una lista de widgets, no una cadena HTML.
    const showTitle = true;
    return Column(
      children: [
        if (showTitle) const Text('Topics / Temas'),
        for (final number in [1, 2, 3]) Text('Lesson / Lección $number'),
      ],
    );
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
