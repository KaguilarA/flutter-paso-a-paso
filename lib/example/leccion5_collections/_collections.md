# 05. Listas y mapas

[Español](_collections.md) · [English](_collections.en.md)

## Qué enseña exactamente este archivo

List, Map, métodos y acceso por clave.

## Paso a paso

1. Lee el [código fuente](_collections.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion5_collections/_collections.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '05. Listas y mapas', child: CollectionsDemo()),
);

class CollectionsDemo extends StatelessWidget {
  const CollectionsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    final topics = <String>['Dart', 'Flutter'];
    final counts = <String, int>{'Flutter': 1};
    // ?? proporciona un valor cuando no existe la clave.
    return Text('${topics.join(', ')}; SQL=${counts['SQL'] ?? 0}');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
