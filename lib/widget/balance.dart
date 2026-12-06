import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:myapp/db/finora_database.dart';
import 'package:myapp/models/finora.dart';

class BalanceChart extends StatefulWidget {
  const BalanceChart({super.key});

  @override
  State<BalanceChart> createState() => _BalanceChartState();
}

class _BalanceChartState extends State<BalanceChart> {
  String selectedPeriod = 'Weekly';
  List<Finora> transactions = [];
  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadTransaction();
  }

  Future<void> loadTransaction() async {
    final data = await FinoraDatabase.instance.getFinora();

    if (!mounted) return;
    setState(() {
      transactions = data;
      isLoading = false;
    });
  }

  List<double> getChartData(String type) {
    final now = DateTime.now();
    int count;
    if (selectedPeriod == 'Weekly') {
      count = 7;
    } else if (selectedPeriod == 'Monthly') {
      count = 12;
    } else {
      count = 5;
    }
    List<double> values = List.filled(count, 0.0);
    for (var transaction in transactions) {
      if (transaction.type != type) {
        continue;
      }
      final date = transaction.date;
      int index = -1;
      if (selectedPeriod == 'Weekly') {
        final startOfWeek = DateTime(
          now.year,
          now.month,
          now.day - (now.weekday - 1),
        );
        final transactionDay = DateTime(date.year, date.month, date.day);
        final difference = transactionDay.difference(startOfWeek).inDays;
        if (difference >= 0 && difference < 7) {
          index = difference;
        }
      } else if (selectedPeriod == 'Monthly') {
        if (date.year == now.year) {
          index = date.month - 1;
        }
      } else {
        final startYear = now.year ;
        if (date.year >= startYear && date.year <= now.year) {
          index = date.year - startYear;
        }
      }
      if (index >= 0 && index < count) {
        values[index] += transaction.amount;
      }
    }
    return values;
  }

  List<String> getLabels() {
    if (selectedPeriod == 'Weekly') {
      return ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    } else if (selectedPeriod == 'Monthly') {
      return [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
    }
    final currentYear = DateTime.now().year;
    return List.generate(5, (index) => (index + currentYear).toString());
  }

  Widget buildChart() {
    final income = getChartData('Income');
    final expense = getChartData('Expense');
    final labels = getLabels();
    final allValues = [...income, ...expense];
    final heightValues = allValues.reduce((a, b) => a > b ? a : b);
    final maxY = heightValues == 0 ? 100.0 : heightValues * 1.2;
    return BarChart(
      BarChartData(
        maxY: maxY,
        alignment: BarChartAlignment.spaceAround,
        gridData: FlGridData(show: true, drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        barGroups: List.generate(labels.length, (index) {
          return BarChartGroupData(
            x: index,
            barsSpace: 5,
            barRods: [
              BarChartRodData(
                toY: income[index],
                color: Colors.green,
                width: 9,
                borderRadius: BorderRadius.circular(4),
              ),
              BarChartRodData(
                toY: expense[index],
                color: Colors.red,
                width: 9,
                borderRadius: BorderRadius.circular(4),
              ),
            ],
          );
        }),
        titlesData: FlTitlesData(
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toInt().toString(),
                  style: const TextStyle(fontSize: 12),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                final index = value.toInt();
                if (index < 0 || index >= labels.length) {
                  return const SizedBox.shrink();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(
                    labels[index],
                    style: const TextStyle(fontSize: 12),
                  ),
                );
              },
            ),
          ),
        ),
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final type = rodIndex == 0 ? 'Income' : 'Expense';
              return BarTooltipItem(
                '$type\n₹${rod.toY.toStringAsFixed(2)}',
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    return Card(
      elevation: 3,
      margin: EdgeInsets.all(10),
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Income vs Expense',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Select Period', style: TextStyle(fontSize: 15)),
                DropdownButton<String>(
                  value: selectedPeriod,
                  items: ['Weekly', 'Monthly', 'Yearly'].map((period) {
                    return DropdownMenuItem(value: period, child: Text(period));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedPeriod = value;
                      });
                    }
                  },
                ),
              ],
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(height: 12, width: 12, color: Colors.green),
                SizedBox(width: 5),
                Text('Income'),
                SizedBox(width: 25),
                Container(height: 12, width: 12, color: Colors.red),
                SizedBox(width: 5),
                Text('Expense'),
              ],
            ),
            SizedBox(height: 25),
            SizedBox(height: 250, child: buildChart()),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: loadTransaction,
                icon: Icon(Icons.refresh),
                label: Text('Refresh'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
