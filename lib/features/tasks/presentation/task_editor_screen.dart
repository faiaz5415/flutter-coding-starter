import 'package:flutter/material.dart';

import '../../../common_widgets/custom_button.dart';
import '../../../common_widgets/custom_text_field.dart';
import '../../../constants/app_sizes.dart';
import '../../../helpers/validators.dart';
import '../model/task.dart';

class TaskEditorScreen extends StatefulWidget {
  const TaskEditorScreen({super.key, this.task});
  final Task? task;
  @override
  State<TaskEditorScreen> createState() => _TaskEditorScreenState();
}

class _TaskEditorScreenState extends State<TaskEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.task?.title);
  }

  @override
  void dispose() {
    _title.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.task == null ? 'New task' : 'Edit task')),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSizes.padding),
        children: [
          Form(
            key: _formKey,
            child: CustomTextField(
              label: 'Task title',
              controller: _title,
              validator: Validators.requiredText,
            ),
          ),
          const SizedBox(height: 20),
          CustomButton(
            label: 'Save task',
            onPressed: () {
              if (_formKey.currentState!.validate())
                Navigator.pop(context, _title.text.trim());
            },
          ),
        ],
      ),
    ),
  );
}
