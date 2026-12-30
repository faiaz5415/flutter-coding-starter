import 'package:equatable/equatable.dart';

class Task extends Equatable {
  const Task({required this.id, required this.title, this.completed = false});
  final int id;
  final String title;
  final bool completed;

  factory Task.fromJson(Object? json) {
    if (json is! Map ||
        json['id'] is! int ||
        json['title'] is! String ||
        json['completed'] is! bool) {
      throw const FormatException('Invalid task');
    }
    return Task(
      id: json['id'] as int,
      title: json['title'] as String,
      completed: json['completed'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {'title': title, 'completed': completed};

  Task copyWith({int? id, String? title, bool? completed}) => Task(
    id: id ?? this.id,
    title: title ?? this.title,
    completed: completed ?? this.completed,
  );

  @override
  List<Object?> get props => [id, title, completed];
}
