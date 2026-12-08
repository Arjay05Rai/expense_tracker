import 'package:expense_tracker/main.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/chart/chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ExpenseBucket filters and totals expenses', () {
    final expenses = [
      Expense(title: 'Lunch', amount: 10, date: DateTime(2026), category: Category.food),
      Expense(title: 'Bus', amount: 3, date: DateTime(2026), category: Category.travel),
    ];
    expect(ExpenseBucket.forCategory(expenses, Category.food).totalExpenses, 10);
    expect(ExpenseBucket.forCategory(expenses, Category.work).totalExpenses, 0);
  });

  testWidgets('Expense tracker displays chart and opens form', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Expense Tracker'), findsOneWidget);
    expect(find.byType(Chart), findsOneWidget);
    expect(find.text('Cheeseburger'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.text('Save Expense'), findsOneWidget);
  });

  testWidgets('Deleting and undoing restores an expense', (tester) async {
    await tester.pumpWidget(const MyApp());
    final item = find.ancestor(of: find.text('Cheeseburger'), matching: find.byType(Dismissible));
    await tester.drag(item, const Offset(-700, 0));
    await tester.pumpAndSettle();
    expect(find.text('Cheeseburger'), findsNothing);
    expect(find.text('Expense Deleted'), findsOneWidget);
    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();
    expect(find.text('Cheeseburger'), findsOneWidget);
  });
}
