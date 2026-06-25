import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../data/data_source/todo_remote_data_source.dart';
import '../../data/repository/http_todo_repository.dart';
import '../../domain/entities/todo.dart';
import '../../domain/repository/todo_repository.dart';
import '../../domain/usecases/load_todos_use_case.dart';

final todoHttpClientProvider = Provider<http.Client>((ref) {
  final client = http.Client();
  ref.onDispose(client.close);
  return client;
});

final todoRemoteDataSourceProvider = Provider<TodoRemoteDataSource>((ref) {
  return DummyJsonTodoRemoteDataSource(ref.watch(todoHttpClientProvider));
});

final todoRepositoryProvider = Provider<TodoRepository>((ref) {
  return HttpTodoRepository(ref.watch(todoRemoteDataSourceProvider));
});

final loadTodosUseCaseProvider = Provider<LoadTodosUseCase>((ref) {
  return LoadTodosUseCase(ref.watch(todoRepositoryProvider));
});

final todoOverviewTodosProvider = FutureProvider<List<Todo>>((ref) {
  return ref.watch(loadTodosUseCaseProvider)();
});
