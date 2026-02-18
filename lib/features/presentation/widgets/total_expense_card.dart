import 'package:expense_tracker_lanjut/features/providers/expense_analytics_provider.dart';
import 'package:expense_tracker_lanjut/features/providers/expense_provider.dart';
import 'package:expense_tracker_lanjut/features/utils/currency_formatter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';

class TotalExpenseCard extends ConsumerWidget {
  const TotalExpenseCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(totalExpenseProvider);
    final budget = ref.watch(monthlyBudgetProvider);
    final isOverBudget = total > budget;


    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: isOverBudget
              ? const [Color(0xFFE53935), Color(0xFFC62828)]
              : const [Color(0xFF4A90E2), Color(0xFF357ABD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: isOverBudget
                ? Colors.red.withValues(alpha: 0.3)
                : Colors.blue.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// 🔥 Text Section
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text( isOverBudget ? "Budget Terlampaui" :            "Total Pengeluaran",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
              const SizedBox(height: 8),
              Text(CurrencyFormatter.format(total),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          /// 🔥 Icon Section
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: Icon( isOverBudget ? Icons.warning_amber_rounded :
              Icons.account_balance_wallet_outlined,
              color: Colors.white,
              size: 28,
            ),
          ),
        ],
      ),
    );
  }
}
