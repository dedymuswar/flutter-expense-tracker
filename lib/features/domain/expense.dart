
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
final formatter = DateFormat.yMd();
enum Category {
  makan,
  minum,
  liburan,
  lainnya
}

const categoryIcons = {
  Category.makan: Icons.lunch_dining_sharp,
  Category.minum: Icons.local_drink_sharp,
  Category.liburan: Icons.flight_takeoff_sharp,
  Category.lainnya: Icons.work_outline_rounded,
};

class Expense {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final Category category;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.date,
    required this.category,
  });

  String get formattedDate {
    return formatter.format(date);
  }
}