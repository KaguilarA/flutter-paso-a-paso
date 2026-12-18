# 02. Tipos de Dart

[Español](_types.md) · [English](_types.en.md)

## Qué enseña exactamente este archivo

int, double, bool y tipos estáticos.

## Paso a paso

1. Lee el [código fuente](_types.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion2_types/_types.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '02. Tipos de Dart', child: TypesDemo()));

class TypesDemo extends StatelessWidget {
  const TypesDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // var infiere un tipo; dynamic desactiva parte del análisis y no es necesario aquí.
    const int age = 30;
    const double price = 9.5;
    const bool active = true;
    return const Text('age=$age price=$price active=$active');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
