import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/tasks/bloc/task_bloc.dart';
import '../features/tasks/presentation/task_screen.dart';
import 'di.dart';

abstract final class Routes {
  static const home = '/';
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    return MaterialPageRoute<void>(
      settings: settings,
      builder: (_) => BlocProvider(
        create: (_) => locator<TaskBloc>()..add(const LoadTasks()),
        child: const TaskScreen(),
      ),
    );
  }
}
