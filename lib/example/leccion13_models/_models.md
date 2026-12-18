# 13. Modelos y datos

[Español](_models.md) · [English](_models.en.md)

## Qué enseña exactamente este archivo

Clase inmutable, constructor y separación de UI.

## Paso a paso

1. Lee el [código fuente](_models.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion13_models/_models.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '13. Modelos y datos', child: ModelsDemo()),
);

class ModelsDemo extends StatelessWidget {
  const ModelsDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // El modelo es Dart puro; no necesita heredar de Widget.
    const task = TaskItem('Learn Flutter');
    return Text('${task.title}: ${task.completed}');
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
