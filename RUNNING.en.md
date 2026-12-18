# Running each lesson

[Español](GUIA_EJECUCION.md) · [English](RUNNING.en.md)

Install the [official SDK](https://docs.flutter.dev/install), check `flutter --version`, and open a terminal in the root. Run `flutter pub get`. Open the gallery with `flutter run -d chrome`. Each file also has its own main:

| Folder | Command |
| --- | --- |
| leccion1_variables | `flutter run -d chrome -t lib/example/leccion1_variables/_variables.dart` |
| leccion2_types | `flutter run -d chrome -t lib/example/leccion2_types/_types.dart` |
| leccion3_functions | `flutter run -d chrome -t lib/example/leccion3_functions/_functions.dart` |
| leccion4_control_flow | `flutter run -d chrome -t lib/example/leccion4_control_flow/_control_flow.dart` |
| leccion5_collections | `flutter run -d chrome -t lib/example/leccion5_collections/_collections.dart` |
| leccion6_null_safety | `flutter run -d chrome -t lib/example/leccion6_null_safety/_null_safety.dart` |
| leccion7_layouts | `flutter run -d chrome -t lib/example/leccion7_layouts/_layouts.dart` |
| leccion8_theme | `flutter run -d chrome -t lib/example/leccion8_theme/_theme.dart` |
| leccion9_stateless | `flutter run -d chrome -t lib/example/leccion9_stateless/_stateless.dart` |
| leccion10_stateful | `flutter run -d chrome -t lib/example/leccion10_stateful/_stateful.dart` |
| leccion11_forms | `flutter run -d chrome -t lib/example/leccion11_forms/_forms.dart` |
| leccion12_navigation | `flutter run -d chrome -t lib/example/leccion12_navigation/_navigation.dart` |
| leccion13_models | `flutter run -d chrome -t lib/example/leccion13_models/_models.dart` |
| leccion14_async | `flutter run -d chrome -t lib/example/leccion14_async/_async.dart` |
| leccion15_lists | `flutter run -d chrome -t lib/example/leccion15_lists/_lists.dart` |
| leccion16_testing | `flutter run -d chrome -t lib/example/leccion16_testing/_testing.dart` |
| leccion17_areas | `flutter run -d chrome -t lib/example/leccion17_areas/_areas.dart` |
| leccion18_oop | `flutter run -d chrome -t lib/example/leccion18_oop/_oop.dart` |

Use `-d web-server` to open the printed URL manually, or choose a device from `flutter devices`. This repo includes web; other targets may require generating platform files and configuring their SDK.

`flutter test` needs no browser: it runs widget tests using a test engine. `flutter build web` checks gallery compilation. Hot reload helps experimentation but replaces neither tests nor all state initialization.
