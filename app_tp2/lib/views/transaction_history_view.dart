import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/account_viewmodel.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../models/transaction.dart';

class TransactionHistoryView extends StatelessWidget {
  const TransactionHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final accountViewModel = Provider.of<AccountViewModel>(context);
    final authViewModel = Provider.of<AuthViewModel>(context);

    if (authViewModel.currentUser != null && accountViewModel.accounts.isNotEmpty) {
      accountViewModel.loadTransactions(accountViewModel.accounts.first.id);
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: accountViewModel.accounts.isEmpty
          ? const Center(child: Text('Aucun compte trouvé'))
          : accountViewModel.transactions.isEmpty
              ? const Center(child: Text('Aucune transaction'))
              : ListView.builder(
                  itemCount: accountViewModel.transactions.length,
                  itemBuilder: (context, index) {
                    final transaction = accountViewModel.transactions[index];
                    return Card(
                      child: ListTile(
                        title: Text('${transaction.type.name} - ${transaction.amount}€'),
                        subtitle: Text('${transaction.description}\n${transaction.formattedDate}'),
                        trailing: Icon(
                          transaction.type == TransactionType.credit ? Icons.arrow_downward : Icons.arrow_upward,
                          color: transaction.type == TransactionType.credit ? Colors.green : Colors.red,
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}