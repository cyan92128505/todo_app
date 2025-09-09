import 'package:todo_app/models/todo_impotance.dart';

class Todo {
  final String id;
  final DateTime createdAt;
  final String content;
  final TodoImpotance impotance;
  final bool isComplated;

  const Todo._({
    required this.id,
    required this.createdAt,
    required this.content,
    required this.impotance,
    required this.isComplated,
  });

  factory Todo.create({
    required String id,
    required DateTime createdAt,
    required String content,
    TodoImpotance? impotance,
    bool isComplated = false,
  }) {
    if (content.trim().isEmpty) {
      throw Exception('Content is empty.');
    }

    return Todo._(
      id: id,
      createdAt: createdAt,
      content: content,
      impotance: impotance ?? TodoImpotance.none,
      isComplated: isComplated,
    );
  }

  Todo copyWith({
    String? content,
    TodoImpotance? impotance,
    bool? isComplated,
  }) {
    return Todo._(
      id: id,
      createdAt: createdAt,
      content: content ?? this.content,
      impotance: impotance ?? this.impotance,
      isComplated: isComplated ?? this.isComplated,
    );
  }
}
