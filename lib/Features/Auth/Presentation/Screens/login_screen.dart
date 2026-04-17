import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../Core/Utils/app_localizations.dart';
import '../../../Common/Language/Widgets/language_toggle.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    const primaryGreen = Color(0xFF4BAF48);
    const secondaryBlue = Color(0xFF0A4673);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB), // Consistent with your other screens
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Dynamic Header with Logo
          SliverToBoxAdapter(
            child: Stack(
              children: [
                Container(
                  height: 320,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [secondaryBlue, Color(0xFF165A8D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(80),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo with a clean, modern white ring
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
                        ),
                        child: Image.asset(
                          'Assets/Images/fuel-logo.png',
                          height: 100,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        t.translate('app_name'),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                ),
                const Positioned(
                  top: 50,
                  right: 20,
                  child: LanguageToggle(),
                ),
              ],
            ),
          ),

          // 2. Form Section
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(32, 40, 32, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  t.translate('login'),
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: secondaryBlue,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  t.translate('enter_credentials'),
                  style: TextStyle(color: Colors.grey[600], fontSize: 15),
                ),
                const SizedBox(height: 32),

                // Modern Input Fields
                _modernInput(t.translate('email'), Icons.alternate_email_rounded, primaryGreen),
                _modernInput(t.translate('password'), Icons.lock_person_outlined, primaryGreen, isPassword: true),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => context.go('/forgot-password'),
                    child: Text(
                      t.translate('forgot_password') ?? "Forgot Password?",
                      style: const TextStyle(color: secondaryBlue, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Action Button
                _buildLoginButton(context, primaryGreen),

                const SizedBox(height: 40),

                // Footer - Instead of a heavy divider, use a subtle text prompt
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(t.translate('no_account') ?? "Don't have an account?", style: TextStyle(color: Colors.grey[600])),
                    TextButton(
                      onPressed: () => context.push('/user-type'),
                      child: Text(
                        t.translate('create_account') ?? "Create Account",
                        style: const TextStyle(color: primaryGreen, fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modernInput(String label, IconData icon, Color accent, {bool isPassword = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: TextField(
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: accent.withOpacity(0.7), size: 22),
          labelText: label,
          labelStyle: TextStyle(color: Colors.grey[500], fontSize: 14),
          floatingLabelStyle: TextStyle(color: accent, fontWeight: FontWeight.bold),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(vertical: 20),
        ),
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context, Color color) {
    final t = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        // Updated to trigger the selection dialog
        onPressed: () => _showRoleSelector(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: Text(
          t.translate('login').toUpperCase(),
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1.5),
        ),
      ),
    );
  }

  void _showRoleSelector(BuildContext context) {
    const secondaryBlue = Color(0xFF0A4673);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text(
          "Select Demo Role",
          style: TextStyle(color: secondaryBlue, fontWeight: FontWeight.bold),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _roleTile(context, "Depo Handler", Icons.warehouse_rounded, '/depo/home'),
            _roleTile(context, "Fuel Station", Icons.local_gas_station_rounded, '/station/home'),
            _roleTile(context, "Vehicle User", Icons.directions_car_filled_rounded, '/vehicle/home'),
          ],
        ),
      ),
    );
  }

  Widget _roleTile(BuildContext context, String title, IconData icon, String route) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF4BAF48)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
      onTap: () {
        Navigator.pop(context); // Close dialog
        context.push(route);      // Navigate to selected flow
      },
    );
  }
}