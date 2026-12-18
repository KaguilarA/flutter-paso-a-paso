# Guía para ejecutar cada lección

[Español](GUIA_EJECUCION.md) · [English](RUNNING.en.md)

Instala el [SDK oficial](https://docs.flutter.dev/install), comprueba `flutter --version` y abre la terminal en la raíz. Ejecuta `flutter pub get`. La galería se abre con `flutter run -d chrome`. Cada archivo también tiene su propio main:

| Carpeta | Comando |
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

Puedes usar `-d web-server` para abrir manualmente la URL indicada, o un dispositivo disponible en `flutter devices`. Este repo incluye web; otros destinos pueden necesitar generar archivos de plataforma y configurar su SDK.

`flutter test` no necesita navegador: ejecuta pruebas de widgets con un motor de pruebas. `flutter build web` verifica compilación de la galería. Hot reload facilita experimentar, pero no reemplaza las pruebas ni reinicializa siempre el estado.
