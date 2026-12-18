# Memoria, garbage collector y limpieza

[Español](MEMORIA.md) · [English](MEMORY.en.md)

## Qué queremos enseñar

Distinguir tres cosas: dejar de usar un valor, recuperar su memoria y cerrar sus recursos externos. Un archivo abierto, una conexión o una suscripción no se resuelven necesariamente al recoger el objeto que los representa.

## Quién administra la memoria

Flutter usa Dart, cuyo runtime administra memoria con GC. Un widget es configuración; State conserva datos entre reconstrucciones. Un callback, caché o listener puede seguir reteniendo un State aunque ya no aparezca visualmente. Rebuild no significa destrucción ni limpieza.

## Cómo limpiar correctamente

En dispose libera TextEditingController, AnimationController y FocusNode que hayas creado, cancela timers y suscripciones que posees, y llama a super.dispose. No liberes recursos prestados que pertenecen a otro componente sin un contrato explícito.

```dart
// Fragmento dentro de State / Fragment inside State.
final controller = TextEditingController();
@override
void dispose() {
  controller.dispose();
  super.dispose();
}
```

El fragmento ilustra la idea; si muestra una función o un método, debe colocarse en el contexto y con los imports del lenguaje. Consulta las lecciones de recursos para ejemplos completos.

## Qué puede salir mal

No crees controladores en build. Comprobar mounted después de await evita actualizar un State desmontado, pero no cancela por sí mismo la petición. Usa DevTools para observar retenciones y comparar snapshots; no fuerces GC como arreglo habitual de una fuga.

## Ejercicio para enseñar

Dibuja quién conserva cada referencia y quién posee cada recurso. Agrega un alias, una salida temprana o una excepción y explica qué se libera, cuándo y qué puede seguir vivo. Distingue los bytes lógicos, la capacidad reservada y la memoria que muestra el sistema operativo: no siempre bajan al mismo tiempo. No uses sleeps ni una llamada forzada al GC para demostrar una garantía inexistente.

## Referencias

[Memoria de Dart](https://dart.dev/overview) · [dispose](https://api.flutter.dev/flutter/widgets/State/dispose.html) · [DevTools memory](https://docs.flutter.dev/tools/devtools/memory)

[README](README.md)
