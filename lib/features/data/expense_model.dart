import 'package:expense_tracker_lanjut/features/domain/expense.dart';
import 'package:hive/hive.dart';

part 'expense_model.g.dart';

@HiveType(typeId:0)
class ExpenseModel extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final double amount;

  @HiveField(3)
  final DateTime date;

  @HiveField(4)
  final int categoryIndex;

  ExpenseModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.categoryIndex, 
  });

  // convert Hive model ke domain
  Expense toDomain(){
    return Expense(
      id: id,
      title: title,
      amount: amount,
      date: date,
      category: Category.values[categoryIndex],
    );
  
  }

  // convert domain ke Hive model
  factory ExpenseModel.fromDomain(Expense expense){
    return ExpenseModel(
      id: expense.id,
      title: expense.title,
      amount: expense.amount,
      date: expense.date,
      categoryIndex: expense.category.index,
    );
  }
}