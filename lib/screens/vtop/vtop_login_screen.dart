import 'package:flutter/material.dart';
import '../../services/mock_vtop_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common/premium_card.dart';
import 'vtop_home_screen.dart';

class VtopLoginScreen extends StatefulWidget {
  const VtopLoginScreen({super.key});

  @override
  State<VtopLoginScreen> createState() => _VtopLoginScreenState();
}

class _VtopLoginScreenState extends State<VtopLoginScreen> {
  final _registerController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _vtopService = MockVtopService();
  bool _isLoading = false;

  Future<void> _handleConnect() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final success = await _vtopService.login(
      _registerController.text,
      _passwordController.text,
    );

    if (mounted) {
      setState(() => _isLoading = false);
      if (success) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => VtopHomeScreen(vtopService: _vtopService)),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid VTOP credentials'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VIT-AP'), backgroundColor: AppTheme.background),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppTheme.primary.withValues(alpha: 0.05),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.school_rounded, size: 64, color: AppTheme.primary),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Connect VTOP',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
              ),
              const SizedBox(height: 8),
              const Text(
                'Sync your academic profile and materials.',
                style: TextStyle(color: AppTheme.textSecondary, fontSize: 16),
              ),
              const SizedBox(height: 48),
              _buildTextField('Register Number', _registerController, Icons.badge_outlined),
              const SizedBox(height: 20),
              _buildTextField('VTOP Password', _passwordController, Icons.lock_outline, isPassword: true),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: _isLoading ? null : _handleConnect,
                child: _isLoading
                    ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.black, strokeWidth: 3))
                    : const Text('Connect Account'),
              ),
              const SizedBox(height: 32),
              PremiumCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.verified_user_outlined, size: 20, color: Colors.greenAccent),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Your credentials are used only for authentication and are never stored.',
                        style: TextStyle(fontSize: 11, color: AppTheme.textSecondary),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, IconData icon, {bool isPassword = false}) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      style: const TextStyle(color: AppTheme.textPrimary),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: AppTheme.textSecondary, fontSize: 14),
        prefixIcon: Icon(icon, color: AppTheme.primary, size: 20),
        filled: true,
        fillColor: AppTheme.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Colors.white10)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppTheme.primary)),
      ),
      validator: (v) => v!.isEmpty ? 'Required field' : null,
    );
  }
}
