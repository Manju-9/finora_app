import 'package:flutter/material.dart';
import 'package:myapp/data/expenseslist.dart';
import 'package:myapp/db/finora_database.dart';
import 'package:myapp/models/finora.dart';
import 'package:myapp/pages/homepage.dart';

class AddingPage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;

  const AddingPage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  State<AddingPage> createState() => _AddingPageState();
}

class _AddingPageState extends State<AddingPage> {
  final titleController = TextEditingController();
  final subtitleController = TextEditingController();
  final amountController = TextEditingController();

  String selectedType = 'Expense';

  bool isLoading = false;

  @override
  void dispose() {
    titleController.dispose();
    subtitleController.dispose();
    amountController.dispose();
    super.dispose();
  }

  Future<void> _addTransaction() async {
    final title = titleController.text.trim();
    final subtitle = subtitleController.text.trim();
    final amount = double.tryParse(amountController.text.trim());

    if (title.isEmpty ||
        subtitle.isEmpty ||
        amount == null ||
        !amount.isFinite ||
        amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter valid transaction details')),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      // INSERT INTO SQLITE

      await FinoraDatabase.instance.insertFinora(
        Finora(
          title: title,
          subtitle: subtitle,
          amount: amount,
          type: selectedType,
          date: DateTime.now(),
        ),
      );

      // REFRESH GLOBAL TRANSACTION LIST

      await refreshTransactions();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Transaction added successfully!')),
      );

      // CLEAR FIELDS

      titleController.clear();
      subtitleController.clear();
      amountController.clear();

      // GO TO HOMEPAGE

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const HomePage(name: '', email: '', phone: ''),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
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
            const Text('Add Transaction'),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                hintText: 'Enter Title',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: subtitleController,
              decoration: const InputDecoration(
                hintText: 'Enter Subtitle',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                hintText: 'Enter Amount',
                prefixText: '₹ ',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            DropdownButtonFormField<String>(
              value: selectedType,

              decoration: const InputDecoration(
                labelText: 'Transaction Type',
                border: OutlineInputBorder(),
              ),

              items: ['Income', 'Expense'].map((type) {
                return DropdownMenuItem(value: type, child: Text(type));
              }).toList(),

              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedType = value;
                  });
                }
              },
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: isLoading ? null : _addTransaction,

              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Add Transaction'),
            ),
          ],
        ),
      ),
    );
  }
}
