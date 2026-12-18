import 'package:material_ui/material_ui.dart';

import 'example/leccion1_variables/_variables.dart' as lesson1;
import 'example/leccion2_types/_types.dart' as lesson2;
import 'example/leccion3_functions/_functions.dart' as lesson3;
import 'example/leccion4_control_flow/_control_flow.dart' as lesson4;
import 'example/leccion5_collections/_collections.dart' as lesson5;
import 'example/leccion6_null_safety/_null_safety.dart' as lesson6;
import 'example/leccion7_layouts/_layouts.dart' as lesson7;
import 'example/leccion8_theme/_theme.dart' as lesson8;
import 'example/leccion9_stateless/_stateless.dart' as lesson9;
import 'example/leccion10_stateful/_stateful.dart' as lesson10;
import 'example/leccion11_forms/_forms.dart' as lesson11;
import 'example/leccion12_navigation/_navigation.dart' as lesson12;
import 'example/leccion13_models/_models.dart' as lesson13;
import 'example/leccion14_async/_async.dart' as lesson14;
import 'example/leccion15_lists/_lists.dart' as lesson15;
import 'example/leccion16_testing/_testing.dart' as lesson16;
import 'example/leccion17_areas/_areas.dart' as lesson17;
import 'example/leccion18_oop/_oop.dart' as lesson18;

class LessonSpec {
  const LessonSpec(this.number, this.title, this.builder);
  final int number;
  final String title;
  final WidgetBuilder builder;
}

final lessons = <LessonSpec>[
  LessonSpec(1, '01. Variables en Dart', (_) => const lesson1.VariablesDemo()),
  LessonSpec(2, '02. Tipos de Dart', (_) => const lesson2.TypesDemo()),
  LessonSpec(3, '03. Funciones', (_) => const lesson3.FunctionsDemo()),
  LessonSpec(
    4,
    '04. Condiciones y colecciones',
    (_) => const lesson4.ControlFlowDemo(),
  ),
  LessonSpec(5, '05. Listas y mapas', (_) => const lesson5.CollectionsDemo()),
  LessonSpec(6, '06. Null safety', (_) => const lesson6.NullSafetyDemo()),
  LessonSpec(
    7,
    '07. Layouts y constraints',
    (_) => const lesson7.LayoutsDemo(),
  ),
  LessonSpec(8, '08. Tema y estilos', (_) => const lesson8.ThemeDemo()),
  LessonSpec(9, '09. Widgets inmutables', (_) => const lesson9.StatelessDemo()),
  LessonSpec(10, '10. Estado local', (_) => const lesson10.CounterDemo()),
  LessonSpec(
    11,
    '11. Formularios y validación',
    (_) => const lesson11.FormDemo(),
  ),
  LessonSpec(12, '12. Navegación', (_) => const lesson12.NavigationDemo()),
  LessonSpec(13, '13. Modelos y datos', (_) => const lesson13.ModelsDemo()),
  LessonSpec(
    14,
    '14. Future y UI asíncrona',
    (_) => const lesson14.AsyncDemo(),
  ),
  LessonSpec(15, '15. Listas y claves', (_) => const lesson15.ListsDemo()),
  LessonSpec(16, '16. Pruebas de widgets', (_) => const lesson16.TestingDemo()),
  LessonSpec(17, '17. Áreas con formulario', (_) => const lesson17.AreasDemo()),
  LessonSpec(18, '18. OOP y composición', (_) => const lesson18.OopDemo()),
];
