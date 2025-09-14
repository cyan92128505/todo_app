import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/providers/todo_list_provider.dart';
import 'package:todo_app/widgets/todo_create_modal.dart';
import 'package:todo_app/widgets/todo_item_tile.dart';

class TodoList extends ConsumerWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(todoListProvider);
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text('Todo List')),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: list.length,
                itemBuilder: (buildContext, index) {
                  return TodoItemTile(todoItem: list[index]);
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) {
              return TodoCreateModal();
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
