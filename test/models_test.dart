import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_paso_a_paso/models/area.dart';
import 'package:flutter_paso_a_paso/models/task.dart';

class FakeNotifier implements Notifier {
  @override
  String send(String message) => 'fake:$message';
}

void main() {
  test('validation rejects text and non-positive/non-finite dimensions', () {
    for (final input in [
      '',
      'text',
      '0',
      '-1',
      'NaN',
      'Infinity',
      '1e999',
      '2,5',
    ]) {
      expect(parsePositive(input), isNull);
    }
    expect(parsePositive(' 2.5 '), 2.5);
  });
  test('formulas and range validation', () {
    expect(calculateArea(Shape.square, 4), 16);
    expect(calculateArea(Shape.triangle, 6, 3), 9);
    expect(calculateArea(Shape.circle, 2), closeTo(12.566370614359172, 1e-10));
    expect(calculateArea(Shape.rectangle, 5, 3), 15);
    expect(() => calculateArea(Shape.square, 0), throwsArgumentError);
    expect(() => calculateArea(Shape.triangle, 2), throwsArgumentError);
    expect(() => calculateArea(Shape.square, 1e308), throwsArgumentError);
    expect(() => calculateArea(Shape.square, 1e-300), throwsArgumentError);
  });
  test('composition uses injected notifier', () {
    final task = MutableTask('Flutter');
    expect(TaskService(FakeNotifier()).complete(task), 'fake:Flutter');
    expect(task.completed, isTrue);
  });
}
