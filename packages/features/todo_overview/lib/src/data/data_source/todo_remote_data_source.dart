import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/todo_dto.dart';

abstract interface class TodoRemoteDataSource {
  Future<List<TodoDto>> fetchTodos();
}

class DummyJsonTodoRemoteDataSource implements TodoRemoteDataSource {
  const DummyJsonTodoRemoteDataSource(this._client);

  final http.Client _client;

  @override
  Future<List<TodoDto>> fetchTodos() async {
    final response = await _client.get(Uri.https('dummyjson.com', '/todos'));

    if (response.statusCode != 200) {
      throw Exception('Failed to load todos (${response.statusCode})');
    }

    final body = jsonDecode(response.body) as Map<String, dynamic>;
    final todosJson = body['todos'] as List<dynamic>;

    return todosJson
        .map((json) => TodoDto.fromJson(json as Map<String, dynamic>))
        .toList(growable: false);
  }
}
