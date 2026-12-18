# Flutter paso a paso

[Español](README.md) · [English](README.en.md)

Aprendiendo Flutter y Dart en público con ayuda de la IA: ejemplos pequeños, comentarios y pruebas para entender lo que ejecuto. Son 18 lecciones para aprender y enseñar; no una afirmación de dominio.

Flutter es un framework de UI; **Dart es el lenguaje**. Una interfaz se describe con widgets y se reconstruye al cambiar estado. No es un lenguaje alternativo a Java o Kotlin. Aquí empezamos con Dart y después trabajamos layouts, estado, formularios, navegación y composición. [Flutter](https://docs.flutter.dev/ui), [Dart](https://dart.dev/language).

## Empezar

Instala Flutter 3.50.3 o compatible (Dart 3.14+) y Chrome. El proyecto incluye destino web para evitar requerir Android Studio o un emulador. Usamos `material_ui`, la biblioteca Material actual, en lugar del import Material de Flutter deprecado.

```sh
flutter pub get
flutter run -d chrome
```

[Ejecutar cada lección](GUIA_EJECUCION.md)

| Lección | Guía |
| --- | --- |
| 1 | [Variables en Dart](lib/example/leccion1_variables/_variables.md) |
| 2 | [Tipos de Dart](lib/example/leccion2_types/_types.md) |
| 3 | [Funciones](lib/example/leccion3_functions/_functions.md) |
| 4 | [Condiciones y colecciones](lib/example/leccion4_control_flow/_control_flow.md) |
| 5 | [Listas y mapas](lib/example/leccion5_collections/_collections.md) |
| 6 | [Null safety](lib/example/leccion6_null_safety/_null_safety.md) |
| 7 | [Layouts y constraints](lib/example/leccion7_layouts/_layouts.md) |
| 8 | [Tema y estilos](lib/example/leccion8_theme/_theme.md) |
| 9 | [Widgets inmutables](lib/example/leccion9_stateless/_stateless.md) |
| 10 | [Estado local](lib/example/leccion10_stateful/_stateful.md) |
| 11 | [Formularios y validación](lib/example/leccion11_forms/_forms.md) |
| 12 | [Navegación](lib/example/leccion12_navigation/_navigation.md) |
| 13 | [Modelos y datos](lib/example/leccion13_models/_models.md) |
| 14 | [Future y UI asíncrona](lib/example/leccion14_async/_async.md) |
| 15 | [Listas y claves](lib/example/leccion15_lists/_lists.md) |
| 16 | [Pruebas de widgets](lib/example/leccion16_testing/_testing.md) |
| 17 | [Áreas con formulario](lib/example/leccion17_areas/_areas.md) |
| 18 | [OOP y composición](lib/example/leccion18_oop/_oop.md) |

## Verificación

```sh
flutter analyze
flutter test
flutter build web
```

El formulario de áreas valida medidas positivas y finitas. Las pruebas comprueban las cuatro figuras y entradas inválidas. La lección de OOP separa modelos, contratos y UI: composición e inyección en lugar de herencia por costumbre. Los controladores se liberan en dispose; el GC de Dart no sustituye el cierre de recursos.

## Memoria y recursos

[Garbage collector y limpieza de memoria](MEMORIA.md) explica qué hace el runtime y qué debes liberar explícitamente.
