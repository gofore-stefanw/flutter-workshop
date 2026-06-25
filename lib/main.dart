import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import 'todo.dart';
import 'todo_list.dart';

final todosProvider = FutureProvider<List<Todo>>((ref) async {
  final response = await http.get(Uri.https('dummyjson.com', '/todos'));

  if (response.statusCode != 200) {
    throw Exception('Failed to load todos (${response.statusCode})');
  }

  final body = jsonDecode(response.body) as Map<String, dynamic>;
  final todosJson = body['todos'] as List<dynamic>;

  return todosJson
      .map((json) => Todo.fromJson(json as Map<String, dynamic>))
      .toList();
});

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final todos = ref.watch(todosProvider);

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Todos'), elevation: 1.0),
        body: todos.when(
          data: (todos) => TodoList(todos: todos),
          error: (error, stackTrace) => Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'Could not load todos.\n$error',
                textAlign: TextAlign.center,
              ),
            ),
          ),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
