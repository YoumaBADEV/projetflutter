import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/account_viewmodel.dart';
import '../viewmodels/auth_viewmodel.dart';

class AccountDetailsView extends StatelessWidget {
  const AccountDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final accountViewModel = Provider.of<AccountViewModel>(context);
    final authViewModel = Provider.of<AuthViewModel>(context);

    if (authViewModel.currentUser != null && accountViewModel.accounts.isEmpty) {
      accountViewModel.loadAccounts(authViewModel.currentUser!.id);
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: accountViewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : accountViewModel.accounts.isEmpty
              ? const Center(child: Text('Aucun compte trouvé'))
              : ListView.builder(
                  itemCount: accountViewModel.accounts.length,
                  itemBuilder: (context, index) {
                    final account = accountViewModel.accounts[index];
                    return Card(
                      child: ListTile(
                        title: Text('Compte: ${account.accountNumber}'),
                        subtitle: Text('Solde: ${account.balance}€'),
                        trailing: account.isActive ? const Icon(Icons.check_circle, color: Colors.green) : const Icon(Icons.cancel, color: Colors.red),
                      ),
                    );
                  },
                ),
    );
  }
}