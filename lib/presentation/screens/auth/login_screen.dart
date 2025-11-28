import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/models/user_model.dart';
import 'package:flutter_crypto/core/widgets/bitcoin_indicator.dart';
import '../admin/admin_dashboard.dart';
import '../merchant/merchant_dashboard.dart';
import '../client/client_home.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _authService = AuthService.instance;
  bool _isLoading = false;
  String? _errorMessage;

  Future<void> _signInWithGoogle(String role) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final UserModel? user = await _authService.signInWithGoogle(role);

      if (user != null && mounted) {
        _navigateToRoleScreen(user.role);
      } else if (mounted) {
        setState(() {
          _errorMessage = 'Connexion annulée';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = 'Erreur de connexion: $e';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _navigateToRoleScreen(String role) {
    Widget screen;

    switch (role) {
      case AppConstants.roleAdmin:
        screen = const AdminDashboard();
        break;
      case AppConstants.roleMerchant:
        screen = const MerchantDashboard();
        break;
      case AppConstants.roleClient:
        screen = const ClientHome();
        break;
      default:
        screen = const ClientHome();
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.purple.shade900,
              Colors.purple.shade600,
              Colors.deepPurple.shade400,
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const BitcoinIndicator(showDetails: true, fontSize: 18),
                  const SizedBox(height: 40),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.2),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.shopping_bag,
                      size: 80,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    'ShopVerse',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),

                  const Text(
                    'Marketplace Bitcoin en Temps Réel',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),

                  if (_errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.red.shade100,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(color: Colors.red.shade900),
                      ),
                    ),

                  _buildRoleButton(
                    'Connexion Client',
                    Icons.shopping_cart,
                    AppConstants.roleClient,
                    Colors.blue,
                  ),
                  const SizedBox(height: 16),

                  _buildRoleButton(
                    'Connexion Commerçant',
                    Icons.store,
                    AppConstants.roleMerchant,
                    Colors.orange,
                  ),
                  const SizedBox(height: 16),

                  _buildRoleButton(
                    'Connexion Admin',
                    Icons.admin_panel_settings,
                    AppConstants.roleAdmin,
                    Colors.red,
                  ),
                  const SizedBox(height: 40),

                  const Text(
                    'Connectez-vous avec Google pour commencer',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleButton(
      String label, IconData icon, String role, Color color) {
    return SizedBox(
      width: double.infinity,
      height: 60,
      child: ElevatedButton.icon(
        onPressed: _isLoading ? null : () => _signInWithGoogle(role),
        icon: _isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(icon, size: 28),
        label: Text(
          label,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: 8,
        ),
      ),
    );
  }
}
