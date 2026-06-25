import 'package:flutter_test/flutter_test.dart';
import 'package:todo_overview/todo_overview.dart';

void main() {
  group('LoadTodosUseCase', () {
    test('delegates to the repository', () async {
      final repository = _FakeTodoRepository();
      final useCase = LoadTodosUseCase(repository);

      final todos = await useCase();

      expect(repository.loadTodosCallCount, 1);
      expect(todos, const [
        Todo(
          id: 1,
          description: 'Loaded from repository',
          isCompleted: false,
          userId: 9,
        ),
      ]);
    });
  });
}

class _FakeTodoRepository implements TodoRepository {
  var loadTodosCallCount = 0;

  @override
  Future<List<Todo>> loadTodos() async {
    loadTodosCallCount += 1;

    return const [
      Todo(
        id: 1,
        description: 'Loaded from repository',
        isCompleted: false,
        userId: 9,
      ),
    ];
  }
}
