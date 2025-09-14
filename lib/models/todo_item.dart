import 'package:todo_app/models/todo_importance.dart';

class TodoItem {
  final String id;
  final DateTime createdAt;
  final String content;
  final TodoImportance importance;
  final bool isCompleted;

  TodoItem._({
    required this.id,
    required this.createdAt,
    required this.content,
    required this.importance,
    required this.isCompleted,
  });

  factory TodoItem.create({
    required content,
    required importance,
    required isCompleted,
  }) {
    final now = DateTime.now();

    return TodoItem._(
      id: now.toIso8601String(),
      createdAt: now,
      content: content,
      importance: importance,
      isCompleted: isCompleted,
    );
  }

  TodoItem copyWith({
    String? id,
    DateTime? createdAt,
    String? content,
    TodoImportance? importance,
    bool? isCompleted,
  }) {
    return TodoItem._(
      id: id ?? this.id,
      createdAt: createdAt ?? this.createdAt,
      content: content ?? this.content,
      importance: importance ?? this.importance,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
