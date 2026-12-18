# 01. Variables en Dart

[Español](_variables.md) · [English](_variables.en.md)

## Qué enseña exactamente este archivo

var, final y const dentro de un widget.

## Paso a paso

1. Lee el [código fuente](_variables.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion1_variables/_variables.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '01. Variables en Dart', child: VariablesDemo()),
);

class VariablesDemo extends StatelessWidget {
  const VariablesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // final evita reasignar; const representa un valor constante en compilación.
    final language = 'Dart';
    var count = 1;
    count += 1;
    return Text('$language count=$count');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
