import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/chart/chart_bar.dart';
import 'package:flutter/material.dart';

class Chart extends StatelessWidget {
  const Chart({super.key, required this.expenses});

  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    final buckets = Category.values
        .map((category) => ExpenseBucket.forCategory(expenses, category))
        .toList();
    double maxTotal = 0;
    for (final bucket in buckets) {
      if (bucket.totalExpenses > maxTotal) {
        maxTotal = bucket.totalExpenses;
      }
    }
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (final bucket in buckets)
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Tooltip(
                      message: '${bucket.category.name}: \$${bucket.totalExpenses.toStringAsFixed(2)}',
                      child: ChartBar(
                        fill: maxTotal == 0 ? 0 : bucket.totalExpenses / maxTotal,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Icon(categoryIcons[bucket.category], color: scheme.onSecondaryContainer),
                    Text(bucket.category.name, style: TextStyle(color: scheme.onSecondaryContainer)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
