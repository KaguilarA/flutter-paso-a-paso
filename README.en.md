# Flutter paso a paso

[Español](README.md) · [English](README.en.md)

Learning Flutter and Dart in public with AI support: small examples, comments, and tests to understand what I run. These 18 lessons support learning and teaching rather than claim mastery.

Flutter is a UI framework; **Dart is the language**. Widgets describe an interface and rebuild when state changes. Flutter is not an alternative programming language to Java or Kotlin. We begin with Dart, then cover layouts, state, forms, navigation, and composition. [Flutter](https://docs.flutter.dev/ui), [Dart](https://dart.dev/language).

## Getting started

Install Flutter 3.50.3 or compatible (Dart 3.14+) and Chrome. The project includes a web target so Android Studio or an emulator is unnecessary. We use `material_ui`, the current Material library, instead of Flutter’s deprecated Material import.

```sh
flutter pub get
flutter run -d chrome
```

[Run each lesson](RUNNING.en.md)

| Lesson | Guide |
| --- | --- |
| 1 | [Variables in Dart](lib/example/leccion1_variables/_variables.en.md) |
| 2 | [Dart types](lib/example/leccion2_types/_types.en.md) |
| 3 | [Functions](lib/example/leccion3_functions/_functions.en.md) |
| 4 | [Conditions and collections](lib/example/leccion4_control_flow/_control_flow.en.md) |
| 5 | [Lists and maps](lib/example/leccion5_collections/_collections.en.md) |
| 6 | [Null safety](lib/example/leccion6_null_safety/_null_safety.en.md) |
| 7 | [Layouts and constraints](lib/example/leccion7_layouts/_layouts.en.md) |
| 8 | [Theme and styles](lib/example/leccion8_theme/_theme.en.md) |
| 9 | [Immutable widgets](lib/example/leccion9_stateless/_stateless.en.md) |
| 10 | [Local state](lib/example/leccion10_stateful/_stateful.en.md) |
| 11 | [Forms and validation](lib/example/leccion11_forms/_forms.en.md) |
| 12 | [Navigation](lib/example/leccion12_navigation/_navigation.en.md) |
| 13 | [Models and data](lib/example/leccion13_models/_models.en.md) |
| 14 | [Future and asynchronous UI](lib/example/leccion14_async/_async.en.md) |
| 15 | [Lists and keys](lib/example/leccion15_lists/_lists.en.md) |
| 16 | [Widget tests](lib/example/leccion16_testing/_testing.en.md) |
| 17 | [Areas with a form](lib/example/leccion17_areas/_areas.en.md) |
| 18 | [OOP and composition](lib/example/leccion18_oop/_oop.en.md) |

## Verification

```sh
flutter analyze
flutter test
flutter build web
```

The area form validates positive finite dimensions. Tests check all four shapes and invalid input. The OOP lesson separates models, contracts, and UI using composition and injection rather than habitual inheritance. Controllers are released in dispose; Dart GC does not replace resource cleanup.

## Memory and resources

[Garbage collection and memory cleanup](MEMORY.en.md) explains what the runtime does and what you must release explicitly.
