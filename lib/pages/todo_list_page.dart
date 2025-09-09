import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/pages/todo_term.dart';
import 'package:todo_app/providers/todo_list_provider.dart';
import 'package:todo_app/widgets/todo_add_sheet.dart';

class TodoListPage extends ConsumerWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todoList = ref.watch(todoListProvider);

    return Scaffold(
      appBar: AppBar(title: Text('Todo List'), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: todoList.length,
                itemBuilder: (buildContext, index) =>
                    TodoTerm(todo: todoList[index]),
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
            builder: (buildContext) {
              return TodoAddSheet();
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
