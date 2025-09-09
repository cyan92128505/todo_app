import 'package:todo_app/models/todo_importance.dart';

class Todo {
  final String id;
  final DateTime createdAt;
  final String content;
  final TodoImportance importance;
  final bool isCompleted;

  const Todo._({
    required this.id,
    required this.createdAt,
    required this.content,
    required this.importance,
    required this.isCompleted,
  });

  factory Todo.create({
    required String id,
    required DateTime createdAt,
    required String content,
    TodoImportance? importance,
    bool isCompleted = false,
  }) {
    if (content.trim().isEmpty) {
      throw Exception('Content is empty.');
    }

    return Todo._(
      id: id,
      createdAt: createdAt,
      content: content,
      importance: importance ?? TodoImportance.none,
      isCompleted: isCompleted,
    );
  }

  Todo copyWith({
    String? content,
    TodoImportance? importance,
    bool? isCompleted,
  }) {
    return Todo._(
      id: id,
      createdAt: createdAt,
      content: content ?? this.content,
      importance: importance ?? this.importance,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
