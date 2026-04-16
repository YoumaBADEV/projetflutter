import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/account_viewmodel.dart';
import 'account_details_view.dart';
import 'transfer_view.dart';
import 'transaction_history_view.dart';
import 'admin_dashboard_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    AccountDetailsView(),
    TransferView(),
    TransactionHistoryView(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = Provider.of<AuthViewModel>(context);
    final accountViewModel = Provider.of<AccountViewModel>(context);

    if (authViewModel.currentUser != null) {
      if (authViewModel.currentUser!.isAdmin) {
        return const AdminDashboardView();
      }
      accountViewModel.loadAccounts(authViewModel.currentUser!.id);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestion Bancaire'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => authViewModel.signOut(),
          ),
        ],
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance),
            label: 'Compte',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.send),
            label: 'Transfert',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.history),
            label: 'Historique',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        onTap: _onItemTapped,
      ),
    );
  }
}