class Finora {
  final int? id;
  final String title;
  final String subtitle;
  final double amount;
  final String type;
  final DateTime date;

  Finora({
    this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'amount': amount,
      'type': type,
      'date': date.toIso8601String(),
    };
  }

  factory Finora.fromMap(Map<String, dynamic> map) {
    return Finora(
      id: map['id'] as int?,
      title: map['title'] as String,
      subtitle: map['subtitle'] as String,
      amount: (map['amount'] as num).toDouble(),
      type: map['type'] as String? ?? 'Expense',
      date: DateTime.parse(map['date'] as String),
    );
  }
}