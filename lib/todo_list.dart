import 'package:flutter/material.dart';

import 'todo.dart';
import 'todo_card.dart';

class TodoList extends StatelessWidget {
  const TodoList({required this.todos, super.key});

  final List<Todo> todos;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: todos.length,
      itemBuilder: (context, index) {
        return TodoCard(todo: todos[index]);
      },
    );
  }
}
