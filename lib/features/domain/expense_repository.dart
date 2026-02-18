import 'package:expense_tracker_lanjut/features/domain/expense.dart';

abstract class ExpenseRepository {
  Future<List<Expense>> getExpenses();
  Future<Expense> addExpense({
    required String title,
    required double amount,
    required DateTime date,
    required Category category,
  });
  Future<void> removeExpense(String id);
  Future<List<Expense>> getByMonth(DateTime month);
}

