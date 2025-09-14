import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo_importance.dart';
import 'package:todo_app/models/todo_item.dart';

class TodoListNotifier extends Notifier<List<TodoItem>> {
  @override
  List<TodoItem> build() {
    return [];
  }

  void addTodoItem({
    required String content,
    TodoImportance importance = TodoImportance.none,
  }) {
    state = [
      ...state,
      TodoItem.create(
        content: content,
        importance: importance,
        isCompleted: false,
      ),
    ];
  }

  void toggleTodoItem(String id) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(isCompleted: !todo.isCompleted)
        else
          todo,
    ];
  }

  void deleteTodoItem(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }
}

final todoListProvider = NotifierProvider(TodoListNotifier.new);
