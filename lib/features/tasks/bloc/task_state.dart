part of 'task_bloc.dart';

enum TaskStatus { initial, loading, success, failure }

class TaskState extends Equatable {
  const TaskState({
    this.status = TaskStatus.initial,
    this.tasks = const [],
    this.query = '',
    this.saving = false,
    this.message,
  });
  final TaskStatus status;
  final List<Task> tasks;
  final String query;
  final bool saving;
  final String? message;

  List<Task> get visibleTasks => tasks
      .where(
        (task) => task.title.toLowerCase().contains(query.toLowerCase().trim()),
      )
      .toList();

  TaskState copyWith({
    TaskStatus? status,
    List<Task>? tasks,
    String? query,
    bool? saving,
    String? message,
  }) => TaskState(
    status: status ?? this.status,
    tasks: tasks == null ? this.tasks : List.unmodifiable(tasks),
    query: query ?? this.query,
    saving: saving ?? this.saving,
    message: message,
  );

  @override
  List<Object?> get props => [status, tasks, query, saving, message];
}
