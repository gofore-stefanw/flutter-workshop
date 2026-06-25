import '../../domain/entities/todo.dart';
import '../../domain/repository/todo_repository.dart';
import '../data_source/todo_remote_data_source.dart';
import '../models/todo_dto.dart';

class HttpTodoRepository implements TodoRepository {
  const HttpTodoRepository(this._dataSource);

  final TodoRemoteDataSource _dataSource;

  @override
  Future<List<Todo>> loadTodos() async {
    final todos = await _dataSource.fetchTodos();

    return todos.map(_mapTodo).toList(growable: false);
  }

  Todo _mapTodo(TodoDto dto) {
    return Todo(
      id: dto.id,
      description: dto.todo,
      isCompleted: dto.completed,
      userId: dto.userId,
    );
  }
}
