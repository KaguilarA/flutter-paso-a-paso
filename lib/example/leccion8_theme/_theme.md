# 08. Tema y estilos

[Español](_theme.md) · [English](_theme.en.md)

## Qué enseña exactamente este archivo

Theme.of, ColorScheme y estilos reutilizables.

## Paso a paso

1. Lee el [código fuente](_theme.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion8_theme/_theme.dart
```

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() =>
    runApp(const LessonShell(title: '08. Tema y estilos', child: ThemeDemo()));

class ThemeDemo extends StatelessWidget {
  const ThemeDemo({super.key});
  @override
  Widget build(BuildContext context) {
    // Leemos el tema del contexto en vez de repetir colores por toda la aplicación.
    final theme = Theme.of(context);
    return Text(
      'Learning Flutter',
      style: theme.textTheme.headlineSmall?.copyWith(
        color: theme.colorScheme.primary,
      ),
    );
  }
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
