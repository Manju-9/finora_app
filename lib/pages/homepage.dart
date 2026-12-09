import 'package:flutter/material.dart';
import 'package:myapp/data/expenseslist.dart';
import 'package:myapp/pages/adding.dart';
import 'package:myapp/pages/login.dart';
import 'package:myapp/pages/overview.dart';
import 'package:myapp/pages/profile.dart';

class HomePage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;

  const HomePage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    refreshTransactions();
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
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              icon: const Icon(Icons.arrow_back),
            ),

            ClipOval(
              child: Image.asset(
                'assets/photos/profile.jpg',
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(width: 10),

            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Finora',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                Text('Welcome to Finora!', style: TextStyle(fontSize: 10)),
              ],
            ),
          ],
        ),
      ),

      body: ValueListenableBuilder<List<Map<String, dynamic>>>(
        valueListenable: transactionsNotifier,

        builder: (context, transactions, child) {
          double income = 0;
          double expense = 0;

          for (var t in transactions) {
            final amount = (t['amount'] as num).toDouble();

            if (t['type'] == 'Income') {
              income += amount;
            } else {
              expense += amount;
            }
          }

          double balance = income - expense;

          return ListView(
            padding: const EdgeInsets.all(15),

            children: [
              // BALANCE CARD
              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.blue.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Total Balance', style: TextStyle(fontSize: 18)),

                    const SizedBox(height: 10),

                    Text(
                      '₹${balance.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Divider(),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Income\n₹${income.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          'Expense\n₹${expense.toStringAsFixed(2)}',
                          style: const TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              if (transactions.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(30),
                    child: Text('No transactions available'),
                  ),
                )
              else
                ...transactions.map((t) {
                  final isIncome = t['type'] == 'Income';

                  final amount = (t['amount'] as num).toDouble();

                  return Card(
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isIncome
                            ? Colors.green.shade100
                            : Colors.red.shade100,

                        child: Icon(
                          isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                        ),
                      ),

                      title: Text(t['title']),

                      subtitle: Text(t['subtitle']),

                      trailing: Text(
                        '${isIncome ? '+' : '-'}₹${amount.toStringAsFixed(2)}',
                        style: TextStyle(
                          color: isIncome ? Colors.green : Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }),
            ],
          );
        },
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        currentIndex: 0,

        selectedItemColor: Colors.blue,

        unselectedItemColor: Colors.grey,

        onTap: (value) {
          if (value == 0) {
            return;
          }

          Widget page;

          if (value == 1) {
            page = OverviewPage(
              name: widget.name,
              email: widget.email,
              phone: widget.phone,
            );
          } else if (value == 2) {
            page = AddingPage(
              name: widget.name,
              email: widget.email,
              phone: widget.phone,
            );
          } else {
            page = ProfilePage(
              name: widget.name,
              email: widget.email,
              phone: widget.phone,
            );
          }

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => page),
          );
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Overview',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 30),
            label: 'Add',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
