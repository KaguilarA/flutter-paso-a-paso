# Memory, garbage collection, and cleanup

[Español](MEMORIA.md) · [English](MEMORY.en.md)

## What we want to teach

Distinguish three things: stopping use of a value, reclaiming its memory, and closing external resources. Collecting an object does not necessarily resolve an open file, connection, or subscription it represents.

## Who manages memory

Flutter uses Dart, whose runtime manages memory with GC. A widget is configuration; State retains data across rebuilds. A callback, cache, or listener may retain State after it disappears visually. Rebuilding means neither destruction nor cleanup.

## How to clean up correctly

In dispose, release TextEditingController, AnimationController, and FocusNode objects you created, cancel owned timers and subscriptions, and call super.dispose. Do not release borrowed resources owned by another component without an explicit contract.

```dart
// Fragmento dentro de State / Fragment inside State.
final controller = TextEditingController();
@override
void dispose() {
  controller.dispose();
  super.dispose();
}
```

This fragment illustrates the idea; a function or method needs its language context and imports. See the resource lessons for complete examples.

## What can go wrong

Do not create controllers in build. Checking mounted after await avoids updating unmounted State, but does not itself cancel the request. Use DevTools to observe retained objects and compare snapshots; forcing GC is not a routine leak fix.

## Teaching exercise

Draw who retains each reference and who owns each resource. Add an alias, early return, or exception and explain what is released, when, and what may remain alive. Distinguish logical bytes, reserved capacity, and OS-reported memory: they do not always decrease together. Do not use sleeps or forced GC to demonstrate a nonexistent guarantee.

## References

[Memoria de Dart](https://dart.dev/overview) · [dispose](https://api.flutter.dev/flutter/widgets/State/dispose.html) · [DevTools memory](https://docs.flutter.dev/tools/devtools/memory)

[README](README.en.md)
