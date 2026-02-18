import 'package:expense_tracker_lanjut/features/domain/expense.dart';
import 'package:expense_tracker_lanjut/features/domain/expense_repository.dart';
import 'package:expense_tracker_lanjut/features/providers/repository_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

class ExpenseNotifier extends AsyncNotifier<List<Expense>> {
  late final ExpenseRepository _repository;

  @override
  Future<List<Expense>> build() async {
    _repository = ref.read(expenseRepositoryProvider);
    return _repository.getExpenses();
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    required DateTime date,
    required Category category,
  }) async {
    print('addExpense called');
    final newExpense = await _repository.addExpense(
      title: title,
      amount: amount,
      date: date,
      category: category,
    );

    print('newExpense from repository: $newExpense');
    final previousExpenses = state.value ?? [];
    final updatedExpenses = [newExpense, ...previousExpenses];
    updatedExpenses.sort((a, b) => b.date.compareTo(a.date));
    state = AsyncData(updatedExpenses);
    print('state updated: ${state.value}');
  }

  Future<void> removeExpense(String id) async {
    await _repository.removeExpense(id);
    final previousExpenses = state.value ?? [];
    state = AsyncData(
      previousExpenses.where((expense) => expense.id != id).toList(),
    );
  }
}

final expenseProvider = AsyncNotifierProvider<ExpenseNotifier, List<Expense>>(
  ExpenseNotifier.new,
);

final totalExpenseProvider = Provider<double>((ref) {
  final expensesAsync = ref.watch(expenseProvider);

  return expensesAsync.when(
    data: (expenses) => expenses.fold(0, (sum, e) => sum + e.amount),
    loading: () => 0,
    error: (_, __) => 0,
  );
});

final selectedMonthProvider = StateProvider<DateTime>((ref) {
  return DateTime.now();
});

final monthlyExpensesProvider = Provider<List<Expense>>((ref) {
  // 1. Dengarkan perubahan pada bulan yang dipilih
  final month = ref.watch(selectedMonthProvider);
  // 2. Dengarkan perubahan pada daftar pengeluaran utama
  final expensesAsync = ref.watch(expenseProvider);

  // 3. Saat data tersedia, filter di memori. Ini sangat cepat!
  return expensesAsync.when(
    data: (expenses) => expenses.where((expense) {
      return expense.date.year == month.year && expense.date.month == month.month;
    }).toList(),
    loading: () => [], // Kembalikan daftar kosong saat sedang memuat
    error: (_, __) => [], // Kembalikan daftar kosong jika terjadi error
  );
});

final monthlyTotalProvider = Provider<double>((ref) {
  final monthlyExpenses = ref.watch(monthlyExpensesProvider);
  return monthlyExpenses.fold(0, (sum, expense) => sum + expense.amount);
});
