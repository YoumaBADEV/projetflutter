import 'package:intl/intl.dart';

enum TransactionType {
  transfer,
  credit,
  debit,
}

class Transaction {
  final String id;
  final String? fromAccountId; // Nullable pour les crédits externes si nécessaire
  final String? toAccountId;   // Nullable pour les débits externes si nécessaire
  final double amount;
  final TransactionType type;
  final DateTime timestamp;
  final String description;

  Transaction({
    required this.id,
    this.fromAccountId,
    this.toAccountId,
    required this.amount,
    required this.type,
    required this.timestamp,
    required this.description,
  }) {
    if (amount <= 0) {
      throw ArgumentError('Le montant de la transaction doit être positif.');
    }
  }

  factory Transaction.fromMap(Map<String, dynamic> data) {
    return Transaction(
      id: data['id'] as String,
      fromAccountId: data['fromAccountId'] as String?,
      toAccountId: data['toAccountId'] as String?,
      amount: (data['amount'] as num).toDouble(),
      type: TransactionType.values.firstWhere(
        (e) => e.name == data['type'] as String,
        orElse: () => throw ArgumentError('Type de transaction invalide: ${data['type']}'),
      ),
      timestamp: DateTime.parse(data['timestamp'] as String),
      description: data['description'] as String,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'fromAccountId': fromAccountId,
      'toAccountId': toAccountId,
      'amount': amount,
      'type': type.name,
      'timestamp': timestamp.toIso8601String(),
      'description': description,
      'involvedAccounts': [if (fromAccountId != null) fromAccountId, if (toAccountId != null) toAccountId],
    };
  }

  String get formattedDate => DateFormat('dd/MM/yyyy HH:mm').format(timestamp);

  @override
  String toString() {
    return 'Transaction(id: $id, from: $fromAccountId, to: $toAccountId, amount: $amount, type: ${type.name}, date: $formattedDate, desc: $description)';
  }
}