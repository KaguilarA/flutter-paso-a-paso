# 12. Navegación

[Español](_navigation.md) · [English](_navigation.en.md)

## Qué enseña exactamente este archivo

Navigator, rutas, push y pop.

## Paso a paso

1. Lee el [código fuente](_navigation.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion12_navigation/_navigation.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '12. Navegación', child: NavigationDemo()));

class NavigationDemo extends StatelessWidget {
  const NavigationDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // El Navigator administra una pila de pantallas; volver elimina la ruta superior.
    return FilledButton(
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => const Scaffold(
              body: Center(child: Text('Second screen / Segunda pantalla')),
            ),
          ),
        );
      },
      child: const Text('Open screen / Abrir pantalla'),
    );
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
