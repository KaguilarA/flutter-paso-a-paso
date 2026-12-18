# 10. Estado local

[Español](_stateful.md) · [English](_stateful.en.md)

## Qué enseña exactamente este archivo

StatefulWidget, State y setState.

## Paso a paso

1. Lee el [código fuente](_stateful.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion10_stateful/_stateful.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '10. Estado local', child: CounterDemo()));

class CounterDemo extends StatefulWidget {
  const CounterDemo({super.key});
  @override
  State<CounterDemo> createState() => _CounterDemoState();
}

class _CounterDemoState extends State<CounterDemo> {
  int count = 0;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text('Count / Contador: $count'),
      // setState cambia el dato y solicita reconstruir esta parte de la UI.
      FilledButton(
        key: const Key('increment'),
        onPressed: () => setState(() => count++),
        child: const Text('+1'),
      ),
    ],
  );
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
