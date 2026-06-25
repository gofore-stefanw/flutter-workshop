import '../entities/todo.dart';
import '../repository/todo_repository.dart';

class LoadTodosUseCase {
  const LoadTodosUseCase(this._repository);

  final TodoRepository _repository;

  Future<List<Todo>> call() {
    return _repository.loadTodos();
  }
}
