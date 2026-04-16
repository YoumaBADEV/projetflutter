import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/account_viewmodel.dart';
import '../utils/transfer_fee_strategy.dart';

class TransferView extends StatefulWidget {
  const TransferView({super.key});

  @override
  State<TransferView> createState() => _TransferViewState();
}

class _TransferViewState extends State<TransferView> {
  final _toAccountController = TextEditingController();
  final _amountController = TextEditingController();
  TransferFeeStrategy _selectedStrategy = StandardTransferFeeStrategy();

  @override
  void dispose() {
    _toAccountController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final accountViewModel = Provider.of<AccountViewModel>(context);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          DropdownButton<TransferFeeStrategy>(
            value: _selectedStrategy,
            items: [
              DropdownMenuItem(
                value: StandardTransferFeeStrategy(),
                child: const Text('Standard (1% frais)'),
              ),
              DropdownMenuItem(
                value: PremiumTransferFeeStrategy(),
                child: const Text('Premium (pas de frais)'),
              ),
              DropdownMenuItem(
                value: BusinessTransferFeeStrategy(),
                child: const Text('Business (0.5% frais)'),
              ),
            ],
            onChanged: (value) {
              setState(() {
                _selectedStrategy = value!;
              });
            },
          ),
          TextField(
            controller: _toAccountController,
            decoration: const InputDecoration(labelText: 'Numéro de compte destinataire'),
          ),
          TextField(
            controller: _amountController,
            decoration: const InputDecoration(labelText: 'Montant'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () async {
              final activeAccounts = accountViewModel.accounts.where((acc) => acc.isActive).toList();
              if (activeAccounts.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Aucun compte actif trouvé')),
                );
                return;
              }
              final fromAccount = activeAccounts.first;
              final amount = double.tryParse(_amountController.text);
              if (amount == null || amount <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Montant invalide')),
                );
                return;
              }
              final success = await accountViewModel.transferMoney(
                fromAccount.id,
                _toAccountController.text,
                amount,
                _selectedStrategy,
              );
              if (success) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Transfert réussi')),
                );
                _toAccountController.clear();
                _amountController.clear();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(accountViewModel.error ?? 'Erreur de transfert')),
                );
              }
            },
            child: const Text('Transférer'),
          ),
        ],
      ),
    );
  }
}