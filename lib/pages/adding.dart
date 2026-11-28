import 'package:flutter/material.dart';
import 'package:myapp/data/expenseslist.dart';
import 'package:myapp/pages/homepage.dart';

class AddingPage extends StatefulWidget {
  const AddingPage({super.key});

  @override
  State<AddingPage> createState() => _AddingPageState();
}

class _AddingPageState extends State<AddingPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController subtitleController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  String selectedType = 'Expense';
  List<Map<String, dynamic>> transactions = [];
  
  List<Color> colors = [
    Colors.purple.shade100,
    Colors.blue.shade100,
    Colors.green.shade100,
    Colors.orange.shade100,
    Colors.pink.shade100,
  ];
  void addTransaction() {
    if (titleController.text.isNotEmpty &&
        subtitleController.text.isNotEmpty &&
        amountController.text.isNotEmpty) {
      setState(() {
        transactionsNotifier.value = [
          ...transactionsNotifier.value,
          {
            'title': titleController.text,
            'subtitle': subtitleController.text,
            'amount': amountController.text,
            'type': selectedType,
          },
        ];

        titleController.clear();
        subtitleController.clear();
        amountController.clear();
      });
    }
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
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              icon: Icon(Icons.arrow_back, size: 30),
            ),
            Text('Details'),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 60,
            width: 350,
            child: TextField(
              controller: titleController,
              decoration: InputDecoration(
                hintText: 'Enter Title',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 60,
            width: 350,
            child: TextField(
              controller: subtitleController,
              decoration: InputDecoration(
                hintText: 'Enter SubTitle',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          Container(
            height: 60,
            width: 350,
            child: TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter Amount',
                border: OutlineInputBorder(),
              ),
            ),
          ),
          SizedBox(height: 20),
          DropdownButtonFormField<String>(
            value: selectedType,
            decoration: InputDecoration(
              labelText: 'Transaction Type',
              border: OutlineInputBorder(),
            ),
            items: ['Income', 'Expense'].map((type) {
              return DropdownMenuItem(value: type, child: Text(type));
            }).toList(),
            onChanged: (value) {
              setState(() {
                selectedType = value!;
              });
            },
          ),

          ElevatedButton(
            onPressed: addTransaction,
            child: Text('Add Transaction'),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  padding: EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: colors[index % colors.length],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            transactions[index]['title'],
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(transactions[index]['subtitle']),
                        ],
                      ),
                      Text(
                        '₹${transactions[index]['amount']}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
