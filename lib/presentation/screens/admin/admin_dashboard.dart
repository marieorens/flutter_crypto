import 'package:flutter/material.dart';
import '../../../data/services/auth_service.dart';
import 'package:flutter_crypto/core/widgets/bitcoin_indicator.dart';
import '../auth/login_screen.dart';
import 'admin_users_screen.dart';
import 'admin_shops_screen.dart';
import 'admin_products_screen.dart';
import 'admin_transactions_screen.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService.instance.signOut();
              if (context.mounted) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Bitcoin Indicator
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.red.shade50,
            child: const Center(child: BitcoinIndicator()),
          ),

          // Dashboard Content
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              children: [
                _buildDashboardCard(
                  context,
                  'Utilisateurs',
                  Icons.people,
                  Colors.blue,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => const AdminUsersScreen()),
                    );
                  },
                ),
                _buildDashboardCard(
                  context,
                  'Boutiques',
                  Icons.store,
                  Colors.orange,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => const AdminShopsScreen()),
                    );
                  },
                ),
                _buildDashboardCard(
                  context,
                  'Produits',
                  Icons.inventory,
                  Colors.green,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) => const AdminProductsScreen()),
                    );
                  },
                ),
                _buildDashboardCard(
                  context,
                  'Transactions',
                  Icons.receipt_long,
                  Colors.purple,
                  () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                          builder: (context) =>
                              const AdminTransactionsScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, String title,
      IconData icon, MaterialColor color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [color.shade300, color.shade600],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 64, color: Colors.white),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
