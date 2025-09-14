import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/models/todo_importance.dart';
import 'package:todo_app/providers/todo_list_provider.dart';

class TodoCreateModal extends ConsumerStatefulWidget {
  const TodoCreateModal({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _TodoCreateModalState();
}

class _TodoCreateModalState extends ConsumerState<TodoCreateModal> {
  final _controller = TextEditingController();
  TodoImportance _importance = TodoImportance.none;
  bool get _hasValue => _controller.value.text.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(todoListProvider.notifier);
    return Padding(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
                onPressed: _hasValue
                    ? () {
                        notifier.addTodoItem(
                          content: _controller.value.text,
                          importance: _importance,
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
            decoration: InputDecoration(labelText: 'Content'),
            onChanged: (_) {
              setState(() {});
            },
          ),
          Container(
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text('Importance'),
          ),
          SegmentedButton(
            segments: TodoImportance.values
                .map((ti) => ButtonSegment(value: ti, label: Text(ti.label)))
                .toList(),
            selected: {_importance},
            showSelectedIcon: false,
            onSelectionChanged: (selections) {
              setState(() {
                _importance = selections.first;
              });
            },
          ),
        ],
      ),
    );
  }
}
