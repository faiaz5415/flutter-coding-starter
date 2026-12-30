import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_coding_starter/features/tasks/bloc/task_bloc.dart';
import 'package:flutter_coding_starter/features/tasks/model/task.dart';
import 'package:flutter_coding_starter/features/tasks/repository/task_repository.dart';

void main() {
  const initial = Task(id: 1, title: 'Learn Flutter');

  blocTest<TaskBloc, TaskState>(
    'loads and filters tasks',
    build: () => TaskBloc(MockTaskRepository(seed: [initial])),
    act: (bloc) => bloc
      ..add(const LoadTasks())
      ..add(const SearchTasks('flutter')),
    expect: () => [
      const TaskState(status: TaskStatus.loading),
      const TaskState(status: TaskStatus.success, tasks: [initial]),
      const TaskState(
        status: TaskStatus.success,
        tasks: [initial],
        query: 'flutter',
      ),
    ],
  );

  blocTest<TaskBloc, TaskState>(
    'creates and persists mock task in repository',
    build: () => TaskBloc(MockTaskRepository(seed: [])),
    act: (bloc) => bloc.add(const CreateTask('Practice')),
    expect: () => [
      const TaskState(saving: true),
      const TaskState(
        status: TaskStatus.success,
        tasks: [Task(id: 1, title: 'Practice')],
        message: 'Saved',
      ),
    ],
  );

  test('model decodes valid JSON and rejects invalid input', () {
    expect(
      Task.fromJson({'id': 1, 'title': 'Learn Flutter', 'completed': false}),
      initial,
    );
    expect(() => Task.fromJson({'id': 'bad'}), throwsFormatException);
  });
}
