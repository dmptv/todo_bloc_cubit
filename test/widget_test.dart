import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:todo_bloc_cubit/main.dart';
import 'package:todo_bloc_cubit/features/todo/services/todo_repository.dart';

void main() {
  testWidgets('Adding a todo shows it in the list', (
    WidgetTester tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(MyApp(todoRepository: TodoRepository(prefs)));
    await tester.pumpAndSettle();

    expect(find.text('No todos'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'Buy milk');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No todos'), findsNothing);
  });
}
