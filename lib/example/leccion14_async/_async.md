# 14. Future y UI asíncrona

[Español](_async.md) · [English](_async.en.md)

## Qué enseña exactamente este archivo

FutureBuilder, estados de carga y evitar crear trabajo en build.

## Paso a paso

1. Lee el [código fuente](_async.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion14_async/_async.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '14. Future y UI asíncrona', child: AsyncDemo()),
);

class AsyncDemo extends StatefulWidget {
  const AsyncDemo({super.key});
  @override
  State<AsyncDemo> createState() => _AsyncDemoState();
}

class _AsyncDemoState extends State<AsyncDemo> {
  // Conservamos el Future: reconstruir el widget no debe iniciar otra petición.
  late final Future<int> answer;
  @override
  void initState() {
    super.initState();
    answer = Future<int>.value(42);
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<int>(
    future: answer,
    builder: (_, snapshot) {
      if (snapshot.hasError) return const Text('Error');
      if (!snapshot.hasData) return const CircularProgressIndicator();
      return Text('Answer / Respuesta: ${snapshot.data}');
    },
  );
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
