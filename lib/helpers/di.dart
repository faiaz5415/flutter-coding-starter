import 'package:get_it/get_it.dart';

import '../features/tasks/bloc/task_bloc.dart';
import '../features/tasks/data/task_api.dart';
import '../features/tasks/repository/task_repository.dart';
import '../networks/api_access.dart';
import '../networks/dio/dio.dart';
import '../networks/endpoints.dart';

final locator = GetIt.instance;

void setupLocator({TaskRepository? repository}) {
  locator
    ..registerLazySingleton(() => ApiAccess(DioClient.create()))
    ..registerLazySingleton(() => TaskApi(locator()))
    ..registerLazySingleton<TaskRepository>(
      () =>
          repository ??
          (Endpoints.useMock
              ? MockTaskRepository()
              : RemoteTaskRepository(locator())),
    )
    ..registerFactory(() => TaskBloc(locator()));
}
