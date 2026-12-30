import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../networks/exception_handler/api_exception.dart';
import '../model/task.dart';
import '../repository/task_repository.dart';

part 'task_event.dart';
part 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc(this._repository) : super(const TaskState()) {
    // All events share one sequential queue: mutations and refresh cannot race.
    on<TaskEvent>(_handle, transformer: sequential());
  }

  final TaskRepository _repository;

  Future<void> _handle(TaskEvent event, Emitter<TaskState> emit) async {
    if (event is SearchTasks) {
      emit(state.copyWith(query: event.query));
      return;
    }
    if (event is LoadTasks) {
      emit(state.copyWith(status: TaskStatus.loading));
      try {
        final tasks = await _repository.fetch();
        emit(state.copyWith(status: TaskStatus.success, tasks: tasks));
      } catch (error) {
        emit(
          state.copyWith(status: TaskStatus.failure, message: _message(error)),
        );
      }
      return;
    }
    emit(state.copyWith(saving: true));
    try {
      final edited = [...state.tasks];
      switch (event) {
        case CreateTask(:final title):
          edited.insert(0, await _repository.create(title));
        case UpdateTask(:final task):
          final updated = await _repository.update(task);
          final index = edited.indexWhere((item) => item.id == updated.id);
          if (index >= 0) edited[index] = updated;
        case DeleteTask(:final id):
          await _repository.delete(id);
          edited.removeWhere((item) => item.id == id);
        default:
          return;
      }
      emit(
        state.copyWith(
          status: TaskStatus.success,
          saving: false,
          tasks: edited,
          message: 'Saved',
        ),
      );
    } catch (error) {
      emit(state.copyWith(saving: false, message: _message(error)));
    }
  }

  String _message(Object error) => error is ApiException
      ? error.message
      : 'Something went wrong. Please try again.';
}
