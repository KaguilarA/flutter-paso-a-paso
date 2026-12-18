import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_paso_a_paso/lesson_registry.dart';
import 'package:flutter_paso_a_paso/lesson_shell.dart';

import 'package:flutter_paso_a_paso/example/leccion10_stateful/_stateful.dart';
import 'package:flutter_paso_a_paso/example/leccion11_forms/_forms.dart';
import 'package:flutter_paso_a_paso/example/leccion17_areas/_areas.dart';

void main() {
  for (final lesson in lessons) {
    testWidgets('lesson ${lesson.number} renders', (tester) async {
      await tester.pumpWidget(
        LessonShell(
          title: lesson.title,
          child: Builder(builder: lesson.builder),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  }
  testWidgets('counter responds to tap', (tester) async {
    await tester.pumpWidget(
      const LessonShell(title: 'Counter', child: CounterDemo()),
    );
    await tester.tap(find.byKey(const Key('increment')));
    await tester.pump();
    expect(find.text('Count / Contador: 1'), findsOneWidget);
  });
  testWidgets('form rejects empty input', (tester) async {
    await tester.pumpWidget(
      const LessonShell(title: 'Form', child: FormDemo()),
    );
    await tester.tap(find.byKey(const Key('save_title')));
    await tester.pump();
    expect(find.text('Required / Obligatorio'), findsOneWidget);
  });
  for (final sample in [
    (0, '4', '', '16.00 m²'),
    (1, '6', '3', '9.00 m²'),
    (2, '2', '', '12.57 m²'),
    (3, '5', '3', '15.00 m²'),
  ]) {
    testWidgets('area form shape ${sample.$1}', (tester) async {
      await tester.pumpWidget(
        const LessonShell(title: 'Areas', child: AreasDemo()),
      );
      if (sample.$1 != 0) {
        await tester.tap(find.byKey(const Key('shape')));
        await tester.pumpAndSettle();
        final labels = [
          '1. Cuadrado / Square',
          '2. Triángulo / Triangle',
          '3. Círculo / Circle',
          '4. Rectángulo / Rectangle',
        ];
        await tester.tap(find.text(labels[sample.$1]).last);
        await tester.pumpAndSettle();
      }
      await tester.enterText(find.byKey(const Key('first')), sample.$2);
      if (sample.$3.isNotEmpty)
        await tester.enterText(find.byKey(const Key('second')), sample.$3);
      await tester.tap(find.byKey(const Key('calculate')));
      await tester.pump();
      expect(find.text(sample.$4), findsOneWidget);
    });
  }
  testWidgets('area rejects invalid values before calculating', (tester) async {
    await tester.pumpWidget(
      const LessonShell(title: 'Areas', child: AreasDemo()),
    );
    for (final invalid in ['', 'text', '0', '-1', 'NaN', 'Infinity']) {
      await tester.enterText(find.byKey(const Key('first')), invalid);
      await tester.tap(find.byKey(const Key('calculate')));
      await tester.pump();
      expect(
        find.text('Positive finite number / Número positivo finito'),
        findsOneWidget,
      );
    }
  });
}
