import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo_impotance.dart';
import 'package:todo_app/providers/todo_list_provider.dart';

class TodoAddSheet extends ConsumerStatefulWidget {
  const TodoAddSheet({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TodoAddSheetState();
}

class _TodoAddSheetState extends ConsumerState<TodoAddSheet> {
  final contentFieldController = TextEditingController();
  TodoImpotance _todoImpotance = TodoImpotance.none;

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(todoListProvider.notifier);
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.close),
              ),
              IconButton(
                onPressed: () {
                  notifier.addTodo(
                    content: contentFieldController.value.text,
                    impotance: _todoImpotance,
                  );
                  Navigator.of(context).pop();
                },
                icon: Icon(Icons.save),
              ),
            ],
          ),
          TextField(
            controller: contentFieldController,
            decoration: InputDecoration(labelText: 'Content'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('Impotance'),
          ),
          Center(
            child: SegmentedButton<TodoImpotance>(
              showSelectedIcon: false,
              segments: TodoImpotance.values.map((ti) {
                return ButtonSegment<TodoImpotance>(
                  value: ti,
                  label: Text(ti.label),
                );
              }).toList(),
              selected: {_todoImpotance},
              onSelectionChanged: (selection) {
                setState(() {
                  _todoImpotance = selection.first;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
