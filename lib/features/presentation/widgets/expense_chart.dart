import 'package:expense_tracker_lanjut/features/domain/expense.dart';
import 'package:expense_tracker_lanjut/features/providers/expense_analytics_provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ExpenseChart extends ConsumerWidget {
  const ExpenseChart({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(expenseByCategoryProvider);

    if (data.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
        //   child: const Text('Belum ada data yang ditampilkan'),
        ),
      );
    }
    final total = data.values.fold(0.0, (sum, value) => sum + value);

    final senctions = data.entries.toList().asMap().entries.map((entry) {
      final index = entry.key;
      final amount = entry.value.value;
      final percentage = amount / total * 100;

      return PieChartSectionData(
        value: amount,
        title: "${percentage.toStringAsFixed(1)}%",
        radius: 60,
        color: _getColor(index),
        titleStyle: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      );
    }).toList();
    return Column(
      children: [
        SizedBox(
          height: 250,
          child: PieChart(
            PieChartData(
              sections: senctions,
              centerSpaceRadius: 40,
              sectionsSpace: 2,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Pengeluaran berdasarkan Category',
          style: GoogleFonts.lato(textStyle: Theme.of(  context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 16),
        _Legend(data: data),
      ],
    );
  }

  Color _getColor(int index) {
    const colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
    ];
    return colors[index % colors.length];
  }
}

class _Legend extends StatelessWidget {
  final Map<Category, double> data;
  const _Legend({required this.data});

  @override
  Widget build(BuildContext context) {
    final formatMataUang = NumberFormat("#,##0", "id_ID");
    final entries = data.entries.toList();
    return Column(
      children: entries.asMap().entries.map((entry) {
        final index = entry.key;
        final category = entry.value.key;
        final amount = entry.value.value;

        return Row(
          children: [
            Container(width: 12, height: 12, color: _getColor(index)),
            const SizedBox(width: 8),
            Expanded(child: Text(category.name)),
            Text(formatMataUang.format(amount)),
          ],
        );
      }).toList(),
    );
  }

  Color _getColor(int index) {
    const colors = [
      Colors.blue,
      Colors.red,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.teal,
    ];
    return colors[index % colors.length];
  }
}
