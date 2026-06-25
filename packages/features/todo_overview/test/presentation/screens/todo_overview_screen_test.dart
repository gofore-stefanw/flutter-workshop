import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_overview/todo_overview.dart';

void main() {
  group('TodoOverviewScreen', () {
    testWidgets('shows loading state', (tester) async {
      final completer = Completer<List<Todo>>();
      addTearDown(() {
        if (!completer.isCompleted) {
          completer.complete(const []);
        }
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            todoOverviewTodosProvider.overrideWith((ref) => completer.future),
          ],
          child: const MaterialApp(home: TodoOverviewScreen()),
        ),
      );

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error state', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            todoOverviewTodosProvider.overrideWith((ref) async {
              throw Exception('boom');
            }),
          ],
          child: const MaterialApp(home: TodoOverviewScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('Could not load todos'), findsOneWidget);
      expect(find.textContaining('boom'), findsOneWidget);
    });

    testWidgets('shows empty state', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            todoOverviewTodosProvider.overrideWith((ref) async => const []),
          ],
          child: const MaterialApp(home: TodoOverviewScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No todos'), findsOneWidget);
    });

    testWidgets('shows populated list', (tester) async {
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            todoOverviewTodosProvider.overrideWith((ref) async {
              return const [
                Todo(
                  id: 1,
                  description: 'Learn clean architecture',
                  isCompleted: true,
                  userId: 4,
                ),
                Todo(
                  id: 2,
                  description: 'Ship feature packages',
                  isCompleted: false,
                  userId: 5,
                ),
              ];
            }),
          ],
          child: const MaterialApp(home: TodoOverviewScreen()),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Learn clean architecture'), findsOneWidget);
      expect(find.text('Ship feature packages'), findsOneWidget);
      expect(find.text('User 4'), findsOneWidget);
      expect(find.text('User 5'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsOneWidget);
      expect(find.byIcon(Icons.radio_button_unchecked), findsOneWidget);
    });
  });
}
