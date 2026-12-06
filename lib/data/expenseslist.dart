import 'package:flutter/material.dart';
import 'package:myapp/db/finora_database.dart';
import 'package:myapp/models/finora.dart';

// Global transaction notifier

ValueNotifier<List<Map<String, dynamic>>> transactionsNotifier = ValueNotifier(
  [],
);

// Load transactions from SQLite

Future<void> refreshTransactions() async {
  List<Finora> data = await FinoraDatabase.instance.getFinora();

  transactionsNotifier.value = data.map((transaction) {
    return {
      'id': transaction.id,
      'title': transaction.title,
      'subtitle': transaction.subtitle,
      'amount': transaction.amount,
      'type': transaction.type,
      'date': transaction.date.toIso8601String(),
    };
  }).toList();
}
