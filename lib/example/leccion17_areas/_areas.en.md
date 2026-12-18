# 17. Areas with a form

[Español](_areas.md) · [English](_areas.en.md)

## Exactly what this file teaches

Shape selection, positive validation, state, and tests.

## Step by step

1. Read the [source](_areas.dart). Distinguish data, state, and widgets.
2. Predict the screen and what should change after interaction.
3. From the root, run this lesson:

```sh
flutter pub get
flutter run -d chrome -t lib/example/leccion17_areas/_areas.dart
```

Choose square, triangle, circle, or rectangle and enter dimensions in meters. The form rejects text, empty input, zero, negatives, NaN, and infinity. Triangle height is perpendicular; the circle takes a radius. Expected results are 16.00 for side 4; 9.00 for base 6 and height 3; 12.57 for radius 2; and 15.00 for width 5 and height 3. Results use m².

The [area logic](../../models/area.dart) is pure Dart and also checks out-of-range products. Two-decimal formatting does not change internal precision; a tiny area may display as 0.00.

TextEditingControllers belong to State: release them in dispose and then call super.dispose. GC does not replace that cleanup. `!` on form.currentState is used when pressing a button with the form mounted, not as input validation.

## Commented code

```dart
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/area.dart';

// Each file can start as an independent application.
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
        // The dropdown selects which dimensions to request, not only which label to display.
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

## Practice and teach

Change one property or input, predict its effect, and check it. Explain which data enters the widget and which state it keeps. Add a test expectation when behavior changes.

[README](../../../README.en.md) · [Run](../../../RUNNING.en.md)
