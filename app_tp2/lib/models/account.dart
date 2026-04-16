class Account {
  final String id;
  final String userId;
  final String accountNumber;
  final double balance;
  final bool isActive;

  Account({
    required this.id,
    required this.userId,
    required this.accountNumber,
    required this.balance,
    this.isActive = true,
  }) {
    if (balance < 0) {
      throw ArgumentError('Le solde du compte ne peut pas être négatif.');
    }
  }

  factory Account.fromMap(Map<String, dynamic> data) {
    return Account(
      id: data['id'] as String,
      userId: data['userId'] as String,
      accountNumber: data['accountNumber'] as String,
      balance: (data['balance'] as num).toDouble(),
      isActive: data['isActive'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'accountNumber': accountNumber,
      'balance': balance,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return 'Account(id: $id, userId: $userId, accountNumber: $accountNumber, balance: $balance, isActive: $isActive)';
  }
}