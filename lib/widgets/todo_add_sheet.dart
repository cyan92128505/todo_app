import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo_importance.dart';
import 'package:todo_app/providers/todo_list_provider.dart';

class TodoAddSheet extends ConsumerStatefulWidget {
  const TodoAddSheet({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _TodoAddSheetState();
}

class _TodoAddSheetState extends ConsumerState<TodoAddSheet> {
  final _controller = TextEditingController();
  TodoImportance _todoImportance = TodoImportance.none;
  bool get _canSave => _controller.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(todoListProvider.notifier);
    return Padding(
      padding: EdgeInsets.all(
        16,
      ).copyWith(bottom: MediaQuery.of(context).viewInsets.bottom + 16),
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
                onPressed: _canSave
                    ? () {
                        notifier.addTodo(
                          content: _controller.value.text,
                          importance: _todoImportance,
                        );
                        Navigator.of(context).pop();
                      }
                    : null,
                icon: Icon(Icons.save),
              ),
            ],
          ),
          TextField(
            controller: _controller,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(labelText: 'Content'),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('Importance'),
          ),
          Center(
            child: SegmentedButton<TodoImportance>(
              showSelectedIcon: false,
              segments: TodoImportance.values.map((ti) {
                return ButtonSegment<TodoImportance>(
                  value: ti,
                  label: Text(ti.label),
                );
              }).toList(),
              selected: {_todoImportance},
              onSelectionChanged: (selection) {
                setState(() {
                  _todoImportance = selection.first;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
