part of 'task_bloc.dart';

sealed class TaskEvent {
  const TaskEvent();
}

final class LoadTasks extends TaskEvent {
  const LoadTasks();
}

final class SearchTasks extends TaskEvent {
  const SearchTasks(this.query);
  final String query;
}

final class CreateTask extends TaskEvent {
  const CreateTask(this.title);
  final String title;
}

final class UpdateTask extends TaskEvent {
  const UpdateTask(this.task);
  final Task task;
}

final class DeleteTask extends TaskEvent {
  const DeleteTask(this.id);
  final int id;
}
