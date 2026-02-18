import 'package:expense_tracker_lanjut/features/data/expense_model.dart';
import 'package:expense_tracker_lanjut/features/domain/expense.dart';
import 'package:expense_tracker_lanjut/features/domain/expense_repository.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';

class ExpenseRepositoriesImpl implements ExpenseRepository {
  final Box<ExpenseModel> box;
  final Uuid uuid;
  ExpenseRepositoriesImpl(this.box, this.uuid);

  @override
  Future<List<Expense>> getExpenses() async {
    final expenses = box.values.map((model) => model.toDomain()).toList();

    expenses.sort((a, b) => b.date.compareTo(a.date));

    return expenses;
  }

  @override
  Future<Expense> addExpense({
    required String title,
    required double amount,
    required DateTime date,
    required Category category,
  }) async {
    final newExpense = Expense(
      id: uuid.v4(),
      title: title,
      amount: amount,
      date: date,
      category: category,
    );
    final model = ExpenseModel.fromDomain(newExpense);
    await box.put(model.id, model);
    return newExpense;
  }

  @override
  Future<void> removeExpense(String id) async {
    await box.delete(id);
  }

  @override
  Future<List<Expense>> getByMonth(DateTime month) async {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 1);

    final expenses =
        box.values
            .where(
              (expense) =>
                  expense.date.isAfter(
                    start.subtract(const Duration(seconds: 1)),
                  ) &&
                  expense.date.isBefore(end),
            ).map((e) => e.toDomain())
            .toList()
          ..sort((a, b) => b.date.compareTo(a.date));

    return expenses;
  }
}
