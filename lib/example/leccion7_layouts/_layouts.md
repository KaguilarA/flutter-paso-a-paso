# 07. Layouts y constraints

[Español](_layouts.md) · [English](_layouts.en.md)

## Qué enseña exactamente este archivo

Row, Column, Expanded, Padding y límites del padre.

## Paso a paso

1. Lee el [código fuente](_layouts.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion7_layouts/_layouts.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '07. Layouts y constraints', child: LayoutsDemo()),
);

class LayoutsDemo extends StatelessWidget {
  const LayoutsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Expanded reparte el espacio horizontal; el padre establece los límites disponibles.
    return const Row(
      children: [
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('Left / Izquierda'),
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Text('Right / Derecha'),
          ),
        ),
      ],
    );
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
