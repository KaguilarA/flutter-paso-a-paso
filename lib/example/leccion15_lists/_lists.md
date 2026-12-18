# 15. Listas y claves

[Español](_lists.md) · [English](_lists.en.md)

## Qué enseña exactamente este archivo

ListView.builder, ValueKey e identidad de elementos.

## Paso a paso

1. Lee el [código fuente](_lists.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion15_lists/_lists.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '15. Listas y claves', child: ListsDemo()));

class ListsDemo extends StatelessWidget {
  const ListsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    const topics = ['Dart', 'Flutter', 'SQL'];
    // shrinkWrap permite que esta lista pequeña se mida dentro del scroll de la lección.
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: topics.length,
      itemBuilder: (_, index) =>
          ListTile(key: ValueKey(topics[index]), title: Text(topics[index])),
    );
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
