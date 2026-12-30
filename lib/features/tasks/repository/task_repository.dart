import '../data/task_api.dart';
import '../model/task.dart';

abstract interface class TaskRepository {
  Future<List<Task>> fetch();
  Future<Task> create(String title);
  Future<Task> update(Task task);
  Future<void> delete(int id);
}

class RemoteTaskRepository implements TaskRepository {
  const RemoteTaskRepository(this._api);
  final TaskApi _api;
  @override
  Future<List<Task>> fetch() => _api.fetch();
  @override
  Future<Task> create(String title) => _api.create(title);
  @override
  Future<Task> update(Task task) => _api.update(task);
  @override
  Future<void> delete(int id) => _api.delete(id);
}

/// In-memory for practice: no external API or credentials needed, resets on restart.
class MockTaskRepository implements TaskRepository {
  MockTaskRepository({List<Task>? seed})
    : _tasks = [
        ...(seed ??
            const [
              Task(id: 1, title: 'Review Dart basics', completed: true),
              Task(id: 2, title: 'Practice API integration'),
              Task(id: 3, title: 'Write a BLoC test'),
            ]),
      ] {
    for (final task in _tasks) {
      if (task.id >= _nextId) _nextId = task.id + 1;
    }
  }
  final List<Task> _tasks;
  int _nextId = 1;

  @override
  Future<List<Task>> fetch() async => List.unmodifiable(_tasks);
  @override
  Future<Task> create(String title) async {
    final task = Task(id: _nextId++, title: title);
    _tasks.insert(0, task);
    return task;
  }

  @override
  Future<Task> update(Task task) async {
    final index = _tasks.indexWhere((item) => item.id == task.id);
    if (index < 0) throw StateError('Task not found');
    _tasks[index] = task;
    return task;
  }

  @override
  Future<void> delete(int id) async =>
      _tasks.removeWhere((item) => item.id == id);
}
