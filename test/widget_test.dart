import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_coding_starter/main.dart';
import 'package:flutter_coding_starter/helpers/di.dart';
import 'package:flutter_coding_starter/features/tasks/repository/task_repository.dart';

void main() {
  testWidgets('starter shows demo tasks and search', (tester) async {
    setupLocator(repository: MockTaskRepository());
    await tester.pumpWidget(const StarterApp());
    await tester.pumpAndSettle();
    expect(find.text('Task workspace'), findsOneWidget);
    expect(find.text('Practice API integration'), findsOneWidget);
    expect(find.text('New task'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await locator.reset();
  });
}
