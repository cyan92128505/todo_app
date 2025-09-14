import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo_item.dart';
import 'package:todo_app/providers/todo_list_provider.dart';

class TodoItemTile extends ConsumerWidget {
  final TodoItem todoItem;
  const TodoItemTile({super.key, required this.todoItem});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(todoListProvider.notifier);

    return Dismissible(
      key: ValueKey(todoItem.id),
      direction: DismissDirection.endToStart,
      background: Container(
        color: Colors.red,

        child: Align(
          alignment: Alignment.centerRight,
          child: Icon(Icons.delete, color: Colors.white),
        ),
      ),
      onDismissed: (direction) {
        if (direction == DismissDirection.endToStart) {
          notifier.deleteTodoItem(todoItem.id);
        }
      },
      child: ListTile(
        leading: IconButton(
          onPressed: () {
            notifier.toggleTodoItem(todoItem.id);
          },
          icon: Icon(
            todoItem.isCompleted
                ? Icons.radio_button_checked
                : Icons.radio_button_off,
            color: Theme.of(context).primaryColor,
          ),
        ),

        title: Text(
          todoItem.content,
          style: todoItem.isCompleted
              ? TextStyle(decoration: TextDecoration.lineThrough)
              : null,
        ),
        trailing: Text(
          todoItem.importance.displayPriority,
          style: TextStyle(color: Colors.red),
        ),
      ),
    );
  }
}
