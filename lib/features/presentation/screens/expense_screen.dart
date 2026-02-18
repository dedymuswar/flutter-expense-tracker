import 'package:expense_tracker_lanjut/features/domain/expense.dart';
import 'package:expense_tracker_lanjut/features/presentation/widgets/add_expense_form.dart';
import 'package:expense_tracker_lanjut/features/presentation/widgets/month_selector.dart';
import 'package:expense_tracker_lanjut/features/presentation/widgets/monthly_summary_card.dart';
import 'package:expense_tracker_lanjut/features/providers/expense_provider.dart';
import 'package:expense_tracker_lanjut/features/presentation/widgets/expense_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ExpenseScreen extends ConsumerStatefulWidget {
  const ExpenseScreen({super.key});
  @override
  ConsumerState<ExpenseScreen> createState() => _ExpenseScreenState();
}

class _ExpenseScreenState extends ConsumerState<ExpenseScreen> {
  void _openAddExpenseOverlay() {
    showModalBottomSheet(
      useSafeArea: true,
      isScrollControlled: true,
      context: context,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (ctx) => const AddExpenseForm(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final allExpensesAsync = ref.watch(expenseProvider);
    final monthlyExpenses = ref.watch(monthlyExpensesProvider);
    final formatMataUang = NumberFormat("#,##0", "id_ID");
    return Scaffold(
      appBar: AppBar(title: const Text('Catatan Pengeluaran')),
      body: allExpensesAsync.when(
        data: (_) {
          return CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: MonthSelector(),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: MonthlySummaryCard(),
                ),
              ),
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                  child: ExpenseChart(),
                ),
              ),
              if (monthlyExpenses.isEmpty)
                const SliverToBoxAdapter(
                  child: Column(
                    children: [
                      /// 🔥 Big Icon
                      Icon(
                        Icons.account_balance_wallet_outlined,
                        size: 90,
                        color: Colors.grey,
                      ),
                      const SizedBox(height: 24),

                      /// 🔥 Title
                      const Text(
                        "Belum ada transaksi",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final expense = monthlyExpenses[index];
                    return Dismissible(
                      key: ValueKey(expense.id),
                      onDismissed: (direction) {
                        ref
                            .read(expenseProvider.notifier)
                            .removeExpense(expense.id);
                      },
                      background: Container(
                        color: Theme.of(
                          context,
                        ).colorScheme.error.withOpacity(0.75),
                        margin: const EdgeInsets.symmetric(horizontal: 16),
                      ),
                      child: Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        clipBehavior: Clip
                            .hardEdge, // Penting agar gradient mengikuti lekukan Card
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF357ABD), // Warna dasar Anda
                                Color(
                                  0xFF4A90E2,
                                ), // Versi sedikit lebih terang agar ada dimensi
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          child: ListTile(
                            title: Text(
                              expense.title,
                              style: GoogleFonts.lato(
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: Colors
                                          .white, // Putih agar kontras dengan background biru
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ),
                            leading: Icon(
                              categoryIcons[expense.category],
                              color: Colors.white70,
                            ),
                            subtitle: Text(
                              '${expense.category.name} | ${expense.formattedDate}',
                              style: GoogleFonts.inter(color: Colors.white60),
                            ),
                            trailing: Text(
                              formatMataUang.format(expense.amount),
                              style: GoogleFonts.lato(
                                textStyle: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }, childCount: monthlyExpenses.length),
                ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: _openAddExpenseOverlay,
      ),
    );
  }
}
