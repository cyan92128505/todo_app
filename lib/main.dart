import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todo_app/pages/todo_list_page.dart';

void main() {
  runApp(
    ProviderScope(
      child: MaterialApp(
        title: 'Todo List',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: TodoListPage(),
      ),
    ),
  );
}
