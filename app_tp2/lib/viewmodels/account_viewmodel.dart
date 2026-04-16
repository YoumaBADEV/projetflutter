import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../models/account.dart';
import '../models/transaction.dart';
import '../utils/transfer_fee_strategy.dart';
import '../services/notification_service.dart';

class AccountViewModel extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService();
  final NotificationService _notificationService = NotificationService();
  List<Account> _accounts = [];
  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _error;

  List<Account> get accounts => _accounts;
  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadAccounts(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _accounts = await _dbService.getAccountsByUser(userId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadTransactions(String accountId) async {
    try {
      _transactions = await _dbService.getTransactionsByAccount(accountId);
    } catch (e) {
      _error = e.toString();
    }
    notifyListeners();
  }

  Future<bool> transferMoney(String fromAccountId, String toAccountId, double amount, TransferFeeStrategy feeStrategy) async {
    final fee = feeStrategy.calculateFee(amount);
    final totalAmount = amount + fee;

    final fromAccount = _accounts.firstWhere((acc) => acc.id == fromAccountId);
    if (fromAccount.balance < totalAmount) {
      _error = 'Solde insuffisant';
      notifyListeners();
      return false;
    }

    try {
      // Update balances
      final updatedFromAccount = Account(
        id: fromAccount.id,
        userId: fromAccount.userId,
        accountNumber: fromAccount.accountNumber,
        balance: fromAccount.balance - totalAmount,
      );

      final toAccount = await _dbService.getAccount(toAccountId);
      if (toAccount == null) {
        _error = 'Compte destinataire introuvable';
        notifyListeners();
        return false;
      }

      final updatedToAccount = Account(
        id: toAccount.id,
        userId: toAccount.userId,
        accountNumber: toAccount.accountNumber,
        balance: toAccount.balance + amount,
      );

      await _dbService.updateAccount(updatedFromAccount);
      await _dbService.updateAccount(updatedToAccount);

      // Create transaction
      final transaction = Transaction(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        fromAccountId: fromAccountId,
        toAccountId: toAccountId,
        amount: amount,
        type: TransactionType.transfer,
        timestamp: DateTime.now(),
        description: 'Transfert d\'argent',
      );

      await _dbService.createTransaction(transaction);

      // Notify recipient (local notification for demo)
      await _notificationService.sendNotification('', 'Crédit reçu', 'Vous avez reçu ${amount}€');

      // Reload data
      await loadAccounts(fromAccount.userId);
      await loadTransactions(fromAccountId);

      return true;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  // Admin methods
  Future<void> loadAllAccounts() async {
    _isLoading = true;
    notifyListeners();

    try {
      _accounts = await _dbService.getAllAccounts();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllTransactions() async {
    try {
      _transactions = await _dbService.getAllTransactions();
    } catch (e) {
      _error = e.toString();
    }
    notifyListeners();
  }

  Future<void> suspendAccount(String accountId) async {
    try {
      final account = _accounts.firstWhere((acc) => acc.id == accountId);
      final updatedAccount = Account(
        id: account.id,
        userId: account.userId,
        accountNumber: account.accountNumber,
        balance: account.balance,
        isActive: false,
      );
      await _dbService.updateAccount(updatedAccount);
      await loadAllAccounts(); // Reload
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> activateAccount(String accountId) async {
    try {
      final account = _accounts.firstWhere((acc) => acc.id == accountId);
      final updatedAccount = Account(
        id: account.id,
        userId: account.userId,
        accountNumber: account.accountNumber,
        balance: account.balance,
        isActive: true,
      );
      await _dbService.updateAccount(updatedAccount);
      await loadAllAccounts(); // Reload
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> deleteAccount(String accountId) async {
    try {
      await _dbService.deleteAccount(accountId);
      await loadAllAccounts(); // Reload
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}