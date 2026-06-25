import 'package:device_management/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_overview/todo_overview.dart';

void main() {
  testWidgets('routes to the todo overview screen', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          todoOverviewTodosProvider.overrideWith((ref) async => const []),
        ],
        child: const TodoApp(),
      ),
    );
    await tester.pump();

    expect(find.text('Todos'), findsOneWidget);
    expect(find.text('No todos'), findsOneWidget);
  });
}
