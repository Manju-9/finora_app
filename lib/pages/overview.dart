import 'package:flutter/material.dart';
import 'package:myapp/data/expenseslist.dart';
import 'package:myapp/db/finora_database.dart';
import 'package:myapp/pages/homepage.dart';
import 'package:myapp/widget/balance.dart';

class OverviewPage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;

  const OverviewPage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  bool isChecked = false;
  Set<int> checkedTransactions = {};
  @override
  void initState() {
    super.initState();
    refreshTransactions();
  }

  Future<void> deleteTransaction(int id) async {
    await FinoraDatabase.instance.deleteFinora(id);
    // if (!mounted) return;
    // ScaffoldMessager.of(context).showSnackBar(
    //   const SnackBar(content: Text('Transaction is deleted'),)
    // );

    await refreshTransactions();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HomePage(
                      name: widget.name,
                      email: widget.email,
                      phone: widget.phone,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.arrow_back),
            ),
            const Text(
              'Overview',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),

      body: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: transactionsNotifier,

        builder: (context, transactions, child) {
          return ListView(
            children: [
              // BALANCE CHART
              const BalanceChart(),
              if (transactions.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(30),
                  child: Center(child: Text('No transactions available')),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: transactions.length,
                  itemBuilder: (context, index) {
                    // Your existing transaction item code

                    final transaction = transactions[index];

                    final isIncome = transaction['type'] == 'Income';

                    final amount = (transaction['amount'] as num).toDouble();
                    
                    return Container(
                      margin: const EdgeInsets.all(10),

                      padding: const EdgeInsets.all(15),

                      decoration: BoxDecoration(
                        color: Colors.purple.shade100,
                        borderRadius: BorderRadius.circular(15),
                      ),
                    child: Row(
                      children: [
                        Checkbox(
                            value: checkedTransactions.contains(transaction['id']),
                            key: ValueKey(transaction['id']),
                            onChanged: (bool? newValue) {
                              setState(() {
                                if (newValue == true) {
                                  checkedTransactions.add(transaction['id'] as int);
                                } else {
                                  checkedTransactions.remove(transaction['id']);
                                }
                              });
                            },
                          ),
                     Expanded(

                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(transaction['title'][0].toUpperCase()),
                        ),

                        title: Text(
                          transaction['title'],
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        subtitle: Text(
                          '${transaction['subtitle']}\n${transaction['type']}',
                        ),

                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${isIncome ? '+' : '-'}₹${amount.toStringAsFixed(2)}',
                              style: TextStyle(
                                color: isIncome ? Colors.green : Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                deleteTransaction(transaction['id'] as int);
                              },
                              icon: const Icon(Icons.delete, color: Colors.red),
                            ),
                          ],
                        ),
                        ),
                      ), 
                      ],
                    )
                    );
                  },
                ),
            ],
          );
        },
      ),
    );
  }
}
