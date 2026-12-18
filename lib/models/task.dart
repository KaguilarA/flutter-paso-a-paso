// ES: El modelo no importa Flutter y puede probarse como lógica Dart pura.
// EN: The model does not import Flutter and can be tested as pure Dart logic.
class TaskItem {
  const TaskItem(this.title, {this.completed = false});
  final String title;
  final bool completed;
}

abstract interface class Notifier {
  String send(String message);
}

class ConsoleNotifier implements Notifier {
  @override
  String send(String message) => 'Notice: $message';
}

class MutableTask {
  MutableTask(this.title);
  final String title;
  bool _completed = false;
  bool get completed => _completed;
  void complete() {
    _completed = true;
  }
}

// ES: Composición e inyección: no heredamos TaskService de Notifier.
// EN: Composition and injection: TaskService does not inherit Notifier.
class TaskService {
  TaskService(this.notifier);
  final Notifier notifier;
  String complete(MutableTask task) {
    task.complete();
    return notifier.send(task.title);
  }
}
