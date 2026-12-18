// ES: Áreas con formulario — _areas.md
// EN: Areas with a form — _areas.en.md

import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';
import 'package:flutter_paso_a_paso/models/area.dart';

// ES: Cada archivo puede arrancar como aplicación independiente.
// EN: Each file can start as an independent application.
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
        // ES: El desplegable elige qué medidas pedir, no solo qué etiqueta mostrar.
        // EN: The dropdown selects which dimensions to request, not only which label to display.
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
