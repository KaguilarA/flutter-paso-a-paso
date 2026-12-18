# 18. OOP y composición

[Español](_oop.md) · [English](_oop.en.md)

## Qué enseña exactamente este archivo

Clases, interfaces implícitas, inyección y composición de widgets.

## Paso a paso

1. Lee el [código fuente](_oop.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion18_oop/_oop.dart
```

Dart tiene clases y herencia única; implements adopta el contrato sin heredar su implementación. Aquí el servicio recibe Notifier y contiene un colaborador: composición. La UI también se compone de widgets en vez de crear jerarquías profundas. Los identificadores con _ son privados para la biblioteca, no para cada clase. El [modelo](../../models/task.dart) no importa Flutter y sus contratos pueden probarse sin pantalla.

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '18. OOP y composición', child: OopDemo()));

class OopDemo extends StatelessWidget {
  const OopDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // El servicio recibe un contrato; el widget solo presenta el resultado.
    final task = MutableTask('Learn OOP');
    final service = TaskService(ConsoleNotifier());
    return Text(service.complete(task));
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
