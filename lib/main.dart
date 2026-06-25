import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'todo.dart';
import 'todo_list.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = [
      Todo(id: 1, todo: "Go hiking", completed: false, userId: 1),
      Todo(id: 2, todo: "Eat a cupcake", completed: true, userId: 1),
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Todos'), elevation: 1.0),
        body: TodoList(todos: todos),
      ),
    );
  }
}
