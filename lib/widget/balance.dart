import 'package:flutter/material.dart';
import 'package:myapp/data/expenseslist.dart';

class BalanceWidget extends StatelessWidget {
  const BalanceWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: const Color.fromARGB(255, 196, 227, 221),
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            ValueListenableBuilder(
              valueListenable: transactionsNotifier,
              builder: (context, transactions, child) {
                final income = transactions
                    .where((t) => t['type'] == 'Income')
                    .fold<double>(
                      0.0,
                      (sum, t) =>
                          sum +
                          (double.tryParse(t['amount'].toString()) ?? 0.0),
                    );

                final expense = transactions
                    .where((t) => t['type'] == 'Expense')
                    .fold<double>(
                      0.0,
                      (sum, t) =>
                          sum +
                          (double.tryParse(t['amount'].toString()) ?? 0.0),
                    );

                final balance = income - expense;

                // Your UI starts here
                return Column(
                  children: [
                    Text('Balance:', style: TextStyle(fontSize: 15)),
                    Text(
                      '₹${balance.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text('Income:', style: TextStyle(fontSize: 15)),
                            Text(
                              '₹${income.toStringAsFixed(1)}',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text('Expenses:', style: TextStyle(fontSize: 15)),
                            Text(
                              '₹${expense.toStringAsFixed(1)}',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
