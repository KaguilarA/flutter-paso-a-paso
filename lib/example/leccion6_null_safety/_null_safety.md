# 06. Null safety

[Español](_null_safety.md) · [English](_null_safety.en.md)

## Qué enseña exactamente este archivo

String?, ?. y ??; evitar ! sin una garantía.

## Paso a paso

1. Lee el [código fuente](_null_safety.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion6_null_safety/_null_safety.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '06. Null safety', child: NullSafetyDemo()),
);

class NullSafetyDemo extends StatelessWidget {
  const NullSafetyDemo({super.key});
  @override
  Widget build(BuildContext context) {
    const String? name = null;
    // El acceso seguro devuelve null; ?? define el valor alternativo.
    final length = name?.length ?? 0;
    return Text('Length / Longitud: $length');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
