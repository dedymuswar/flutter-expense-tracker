import 'package:expense_tracker_lanjut/features/domain/expense.dart';
import 'package:expense_tracker_lanjut/features/providers/expense_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final expenseByCategoryProvider = Provider<Map<Category, double>>((ref) {
  final expenses = ref.watch(monthlyExpensesProvider);

  final Map<Category, double> data = {};

  for (var expense in expenses) {
    data.update(
      expense.category,
      (value) => value + expense.amount,
      ifAbsent: () => expense.amount,
    );
  }
  return data;
});

final monthlyBudgetProvider = Provider<double>((ref) {
  return 2000000; // contoh budget 2 juta
});
