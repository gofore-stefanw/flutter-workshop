import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:todo_overview/todo_overview.dart';

void main() {
  group('DummyJsonTodoRemoteDataSource', () {
    test('parses todos from a successful response', () async {
      final dataSource = DummyJsonTodoRemoteDataSource(
        MockClient((request) async {
          expect(request.url, Uri.https('dummyjson.com', '/todos'));

          return http.Response('''
{
  "todos": [
    {
      "id": 1,
      "todo": "Write tests",
      "completed": false,
      "userId": 42
    }
  ]
}
''', 200);
        }),
      );

      final todos = await dataSource.fetchTodos();

      expect(todos, const [
        TodoDto(id: 1, todo: 'Write tests', completed: false, userId: 42),
      ]);
    });

    test('throws when the response is not successful', () async {
      final dataSource = DummyJsonTodoRemoteDataSource(
        MockClient((request) async {
          return http.Response('Server error', 500);
        }),
      );

      expect(dataSource.fetchTodos, throwsException);
    });
  });
}
