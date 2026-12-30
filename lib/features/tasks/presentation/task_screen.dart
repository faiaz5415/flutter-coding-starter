import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../common_widgets/custom_text_field.dart';
import '../../../common_widgets/state_view.dart';
import '../../../constants/app_sizes.dart';
import '../../../helpers/ui_helpers.dart';
import '../../../networks/endpoints.dart';
import '../bloc/task_bloc.dart';
import '../model/task.dart';
import 'task_editor_screen.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({super.key});

  Future<void> _edit(BuildContext context, [Task? task]) async {
    final bloc = context.read<TaskBloc>();
    final title = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => TaskEditorScreen(task: task)),
    );
    if (!context.mounted || title == null || bloc.isClosed) return;
    bloc.add(
      task == null
          ? CreateTask(title)
          : UpdateTask(task.copyWith(title: title)),
    );
  }

  Future<void> _delete(BuildContext context, Task task) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete task?'),
        content: Text(task.title),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (context.mounted && confirmed == true) {
      context.read<TaskBloc>().add(DeleteTask(task.id));
    }
  }

  @override
  Widget build(BuildContext context) => BlocConsumer<TaskBloc, TaskState>(
    listenWhen: (previous, current) =>
        current.message != null && previous.message != current.message,
    listener: (context, state) => showMessage(context, state.message!),
    builder: (context, state) {
      final bloc = context.read<TaskBloc>();
      final busy = state.saving || state.status == TaskStatus.loading;
      final shown = state.visibleTasks;
      return Scaffold(
        appBar: AppBar(
          title: const Text('Task workspace'),
          actions: [
            IconButton(
              tooltip: 'Refresh',
              onPressed: busy ? null : () => bloc.add(const LoadTasks()),
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: busy ? null : () => _edit(context),
          icon: const Icon(Icons.add),
          label: const Text('New task'),
        ),
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 720),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(AppSizes.padding),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Endpoints.useMock
                              ? 'Practice mode · Local demo'
                              : 'Remote API mode',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${state.tasks.where((task) => task.completed).length} of ${state.tasks.length} tasks complete',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          label: 'Search tasks',
                          prefixIcon: const Icon(Icons.search),
                          onChanged: (query) => bloc.add(SearchTasks(query)),
                        ),
                      ],
                    ),
                  ),
                  if (busy) const LinearProgressIndicator(),
                  Expanded(
                    child:
                        state.status == TaskStatus.loading &&
                            state.tasks.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : state.status == TaskStatus.failure &&
                              state.tasks.isEmpty
                        ? StateView(
                            message: state.message ?? 'Unable to load tasks',
                            icon: Icons.cloud_off,
                            onRetry: () => bloc.add(const LoadTasks()),
                          )
                        : shown.isEmpty
                        ? const StateView(
                            message: 'No matching tasks',
                            icon: Icons.inbox_outlined,
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 96),
                            itemCount: shown.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final task = shown[index];
                              return Card(
                                child: ListTile(
                                  onTap: busy
                                      ? null
                                      : () => _edit(context, task),
                                  leading: Checkbox(
                                    value: task.completed,
                                    onChanged: busy
                                        ? null
                                        : (value) => bloc.add(
                                            UpdateTask(
                                              task.copyWith(completed: value),
                                            ),
                                          ),
                                  ),
                                  title: Text(
                                    task.title,
                                    style: TextStyle(
                                      decoration: task.completed
                                          ? TextDecoration.lineThrough
                                          : null,
                                    ),
                                  ),
                                  trailing: IconButton(
                                    tooltip: 'Delete',
                                    icon: const Icon(Icons.delete_outline),
                                    onPressed: busy
                                        ? null
                                        : () => _delete(context, task),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
