import 'package:flutter_test/flutter_test.dart';
import 'package:todo_overview/todo_overview.dart';

void main() {
  group('HttpTodoRepository', () {
    test('maps DTO fields to domain fields', () async {
      final repository = HttpTodoRepository(
        _FakeTodoRemoteDataSource(const [
          TodoDto(id: 7, todo: 'Map this', completed: true, userId: 3),
        ]),
      );

      final todos = await repository.loadTodos();

      expect(todos, const [
        Todo(id: 7, description: 'Map this', isCompleted: true, userId: 3),
      ]);
    });
  });
}

class _FakeTodoRemoteDataSource implements TodoRemoteDataSource {
  const _FakeTodoRemoteDataSource(this._todos);

  final List<TodoDto> _todos;

  @override
  Future<List<TodoDto>> fetchTodos() async {
    return _todos;
  }
}
