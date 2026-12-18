# 03. Funciones

[Español](_functions.md) · [English](_functions.en.md)

## Qué enseña exactamente este archivo

Parámetros, retorno, funciones locales y expresión flecha.

## Paso a paso

1. Lee el [código fuente](_functions.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion3_functions/_functions.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '03. Funciones', child: FunctionsDemo()));

class FunctionsDemo extends StatelessWidget {
  const FunctionsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // => devuelve una expresión; el tipo int describe el resultado.
    int add(int left, int right) => left + right;
    return Text('2 + 3 = ${add(2, 3)}');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
