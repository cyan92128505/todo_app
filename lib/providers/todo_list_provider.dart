import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo.dart';
import 'package:todo_app/models/todo_importance.dart';

class TodoListNotifier extends Notifier<List<Todo>> {
  @override
  List<Todo> build() {
    return [];
  }

  void addTodo({required String content, required TodoImportance importance}) {
    final createdAt = DateTime.now();
    final id = createdAt.toIso8601String();
    final todo = Todo.create(
      id: id,
      createdAt: createdAt,
      content: content,
      importance: importance,
    );

    state = [...state, todo];
  }

  void toggleTodo({required String id}) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(isCompleted: !todo.isCompleted)
        else
          todo,
    ];
  }

  void deleteTodo({required String id}) {
    state = state.where((todo) => todo.id != id).toList();
  }
}

final todoListProvider = NotifierProvider(TodoListNotifier.new);
