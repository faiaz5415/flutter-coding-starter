import '../../../networks/api_access.dart';
import '../../../networks/endpoints.dart';
import '../model/task.dart';

class TaskApi {
  const TaskApi(this._api);
  final ApiAccess _api;

  Future<List<Task>> fetch() => _api.request(
    path: Endpoints.tasks,
    decode: (json) {
      if (json is! List) throw const FormatException('Expected a list');
      return json.map(Task.fromJson).toList();
    },
  );

  Future<Task> create(String title) => _api.request(
    path: Endpoints.tasks,
    method: 'POST',
    body: {'title': title, 'completed': false, 'userId': 1},
    decode: Task.fromJson,
  );

  Future<Task> update(Task task) => _api.request(
    path: Endpoints.task(task.id),
    method: 'PATCH',
    body: task.toJson(),
    decode: Task.fromJson,
  );

  Future<void> delete(int id) => _api.request<void>(
    path: Endpoints.task(id),
    method: 'DELETE',
    decode: (_) {},
  );
}
