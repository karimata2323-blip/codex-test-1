enum TransactionType { cotisation, sortie, entree }

class TransactionEntry {
  const TransactionEntry({
    this.id,
    required this.type,
    required this.memberId,
    required this.amount,
    required this.note,
    required this.date,
  });

  final int? id;
  final TransactionType type;
  final int? memberId;
  final double amount;
  final String note;
  final DateTime date;

  Map<String, Object?> toMap() {
    return {
      'id': id,
      'type': type.name,
      'member_id': memberId,
      'amount': amount,
      'note': note,
      'date': date.toIso8601String(),
    };
  }

  factory TransactionEntry.fromMap(Map<String, Object?> map) {
    return TransactionEntry(
      id: map['id'] as int?,
      type: TransactionType.values.firstWhere(
        (value) => value.name == map['type'],
      ),
      memberId: map['member_id'] as int?,
      amount: map['amount'] as double,
      note: map['note'] as String,
      date: DateTime.parse(map['date'] as String),
    );
  }
}
