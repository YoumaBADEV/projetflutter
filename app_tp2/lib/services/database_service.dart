import 'package:cloud_firestore/cloud_firestore.dart' as firestore;
import '../models/user.dart';
import '../models/account.dart';
import '../models/transaction.dart';

class DatabaseService {
  final firestore.FirebaseFirestore _db = firestore.FirebaseFirestore.instance;

  // ---------------- USERS ----------------
  Future<void> createUser(User user) async {
    try {
      await _db.collection('users').doc(user.id).set(user.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la création de l\'utilisateur: $e');
    }
  }

  Future<User?> getUser(String id) async {
    try {
      final doc = await _db.collection('users').doc(id).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        data['id'] = doc.id;
        return User.fromMap(data);
      }
      return null;
    } catch (e) {
      throw Exception('Erreur lors de la récupération de l\'utilisateur: $e');
    }
  }

  Future<List<User>> getAllUsers() async {
    try {
      final query = await _db.collection('users').get();
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return User.fromMap(data);
      }).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des utilisateurs: $e');
    }
  }

  Future<void> deleteUser(String id) async {
    try {
      // Supprimer l'utilisateur
      await _db.collection('users').doc(id).delete();

      // Supprimer ses comptes (qui supprimeront les transactions associées)
      final accounts = await getAccountsByUser(id);
      for (var account in accounts) {
        await deleteAccount(account.id);
      }
    } catch (e) {
      throw Exception('Erreur lors de la suppression de l\'utilisateur et des données associées: $e');
    }
  }

  // ---------------- ACCOUNTS ----------------
  Future<void> createAccount(Account account) async {
    try {
      await _db.collection('accounts').doc(account.id).set(account.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la création du compte: $e');
    }
  }

  Future<Account?> getAccount(String id) async {
    try {
      final doc = await _db.collection('accounts').doc(id).get();
      if (doc.exists && doc.data() != null) {
        final data = doc.data()!;
        data['id'] = doc.id;
        return Account.fromMap(data);
      }
      return null;
    } catch (e) {
      throw Exception('Erreur lors de la récupération du compte: $e');
    }
  }

  Future<List<Account>> getAccountsByUser(String userId) async {
    try {
      final query = await _db.collection('accounts')
          .where('userId', isEqualTo: userId)
          .get();
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Account.fromMap(data);
      }).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des comptes: $e');
    }
  }

  Future<List<Account>> getAllAccounts() async {
    try {
      final query = await _db.collection('accounts').get();
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Account.fromMap(data);
      }).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des comptes: $e');
    }
  }

  Future<void> updateAccount(Account account) async {
    try {
      await _db.collection('accounts')
          .doc(account.id)
          .set(account.toMap(), firestore.SetOptions(merge: true));
    } catch (e) {
      throw Exception('Erreur lors de la mise à jour du compte: $e');
    }
  }

  Future<void> deleteAccount(String id) async {
    try {
      await _db.collection('accounts').doc(id).delete();

      // Supprimer les transactions liées à ce compte
      final transactions = await _db.collection('transactions')
          .where('involvedAccounts', arrayContains: id)
          .get();
      for (var doc in transactions.docs) {
        await _db.collection('transactions').doc(doc.id).delete();
      }
    } catch (e) {
      throw Exception('Erreur lors de la suppression du compte: $e');
    }
  }

  // ---------------- TRANSACTIONS ----------------
  Future<void> createTransaction(Transaction transaction) async {
    try {
      await _db.collection('transactions').doc(transaction.id).set(transaction.toMap());
    } catch (e) {
      throw Exception('Erreur lors de la création de la transaction: $e');
    }
  }

  Future<List<Transaction>> getTransactionsByAccount(String accountId) async {
    try {
      final query = await _db.collection('transactions')
          .where('involvedAccounts', arrayContains: accountId)
          .orderBy('timestamp', descending: true)
          .get();
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Transaction.fromMap(data);
      }).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des transactions: $e');
    }
  }

  Stream<List<Transaction>> getTransactionsStream(String accountId) {
    return _db.collection('transactions')
        .where('involvedAccounts', arrayContains: accountId)
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs.map((doc) {
          final data = doc.data();
          data['id'] = doc.id;
          return Transaction.fromMap(data);
        }).toList());
  }

  Future<List<Transaction>> getAllTransactions() async {
    try {
      final query = await _db.collection('transactions')
          .orderBy('timestamp', descending: true)
          .get();
      return query.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return Transaction.fromMap(data);
      }).toList();
    } catch (e) {
      throw Exception('Erreur lors de la récupération des transactions: $e');
    }
  }
}
