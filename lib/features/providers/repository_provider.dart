

import 'package:expense_tracker_lanjut/features/data/expense_model.dart';
import 'package:expense_tracker_lanjut/features/data/repostiories/expense_repositories_impl.dart';
import 'package:expense_tracker_lanjut/features/domain/expense_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';

final expenseRepositoryProvider =
    Provider<ExpenseRepository>((ref) {
  final box = Hive.box<ExpenseModel>('expenses');
  return ExpenseRepositoriesImpl(box, const Uuid());
});
