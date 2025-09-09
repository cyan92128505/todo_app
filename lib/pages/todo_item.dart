import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo.dart';
import 'package:todo_app/providers/todo_list_provider.dart';

class TodoItem extends ConsumerWidget {
  final Todo todo;

  const TodoItem({super.key, required this.todo});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(todoListProvider.notifier);
    return Dismissible(
      key: ValueKey(todo.id),
      background: Container(
        color: Colors.red,
        alignment: Alignment.centerRight,
        padding: EdgeInsets.only(right: 16),
        child: Icon(Icons.delete, color: Colors.white),
      ),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        notifier.deleteTodo(id: todo.id);
      },
      child: ListTile(
        leading: IconButton(
          onPressed: () {
            notifier.toggleTodo(id: todo.id);
          },
          icon: Icon(
            todo.isCompleted
                ? Icons.radio_button_checked
                : Icons.radio_button_off,
            color: Theme.of(context).primaryColor,
          ),
        ),
        title: Text(todo.content),
        trailing: Text(
          '!' * todo.importance.priority,
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
