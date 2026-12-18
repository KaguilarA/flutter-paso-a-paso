# 17. Áreas con formulario

[Español](_areas.md) · [English](_areas.en.md)

## Qué enseña exactamente este archivo

Selección de figura, validación positiva, estado y pruebas.

## Paso a paso

1. Lee el [código fuente](_areas.dart). Distingue datos, estado y widgets.
2. Predice la pantalla y qué debería cambiar al interactuar.
3. Desde la raíz ejecuta la lección:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion17_areas/_areas.dart
```

Selecciona cuadrado, triángulo, círculo o rectángulo y escribe sus medidas en metros. El formulario rechaza texto, vacío, cero, negativos, NaN e infinito. El triángulo usa altura perpendicular; el círculo recibe radio. Los resultados esperados son 16.00 para lado 4; 9.00 para base 6 y altura 3; 12.57 para radio 2; 15.00 para ancho 5 y altura 3. El resultado se muestra en m².

La [lógica de áreas](../../models/area.dart) es Dart puro y comprueba también productos fuera de rango. Mostrar dos decimales no cambia la precisión interna; un área muy pequeña puede mostrarse como 0.00.

Los TextEditingController pertenecen al State: se liberan en dispose y después se llama a super.dispose. El GC no sustituye esa limpieza. `!` sobre form.currentState se usa cuando el botón se pulsa con el formulario montado, no como validación de entrada.

## Código comentado

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/area.dart';

// Cada archivo puede arrancar como aplicación independiente.
void main() => runApp(
  const LessonShell(title: '17. Áreas con formulario', child: AreasDemo()),
);

class AreasDemo extends StatefulWidget {
  const AreasDemo({super.key});
  @override
  State<AreasDemo> createState() => _AreasDemoState();
}

class _AreasDemoState extends State<AreasDemo> {
  final form = GlobalKey<FormState>();
  final first = TextEditingController();
  final second = TextEditingController();
  Shape shape = Shape.square;
  String result = '';
  bool get needsSecond => shape == Shape.triangle || shape == Shape.rectangle;
  @override
  void dispose() {
    first.dispose();
    second.dispose();
    super.dispose();
  }

  String? validate(String? text) => parsePositive(text ?? '') == null
      ? 'Positive finite number / Número positivo finito'
      : null;
  String get firstLabel => switch (shape) {
    Shape.square => 'Side / Lado (m)',
    Shape.triangle => 'Base (m)',
    Shape.circle => 'Radius / Radio (m)',
    Shape.rectangle => 'Width / Ancho (m)',
  };
  @override
  Widget build(BuildContext context) => Form(
    key: form,
    child: Column(
      children: [
        // El desplegable elige qué medidas pedir, no solo qué etiqueta mostrar.
        DropdownButton<Shape>(
          key: const Key('shape'),
          value: shape,
          isExpanded: true,
          items: Shape.values
              .map(
                (value) =>
                    DropdownMenuItem(value: value, child: Text(value.label)),
              )
              .toList(),
          onChanged: (value) {
            if (value != null)
              setState(() {
                shape = value;
                result = '';
                form.currentState?.reset();
              });
          },
        ),
        TextFormField(
          key: const Key('first'),
          controller: first,
          decoration: InputDecoration(labelText: firstLabel),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          validator: validate,
        ),
        if (needsSecond)
          TextFormField(
            key: const Key('second'),
            controller: second,
            decoration: const InputDecoration(
              labelText: 'Perpendicular height / Altura perpendicular (m)',
            ),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            validator: validate,
          ),
        const SizedBox(height: 16),
        FilledButton(
          key: const Key('calculate'),
          onPressed: () {
            if (!form.currentState!.validate()) {
              setState(() => result = '');
              return;
            }
            try {
              final area = calculateArea(
                shape,
                parsePositive(first.text)!,
                needsSecond ? parsePositive(second.text) : null,
              );
              setState(() => result = '${area.toStringAsFixed(2)} m²');
            } on ArgumentError {
              setState(
                () => result = 'Area out of range / Área fuera de rango',
              );
            }
          },
          child: const Text('Calculate / Calcular'),
        ),
        Text(result, key: const Key('area_result')),
      ],
    ),
  );
}
```

## Practica y enseña

Cambia una propiedad o una entrada, predice el efecto y compruébalo. Explica qué datos llegan al widget y qué estado conserva. Añade una expectativa a las pruebas cuando cambies comportamiento.

[README](../../../README.md) · [Ejecutar](../../../GUIA_EJECUCION.md)
