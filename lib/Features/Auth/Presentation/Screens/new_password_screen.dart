import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NewPasswordScreen extends StatelessWidget {
  const NewPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF4BAF48);
    const secondaryBlue = Color(0xFF0A4673);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Consistent Branded Header
          SliverToBoxAdapter(
            child: Container(
              height: 260,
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
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 20),
                      ),
                      const Spacer(),
                      const Text(
                        "SECURE\nACCOUNT",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          height: 1.1,
                          letterSpacing: -1,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // 2. Input Fields Section
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(32, 40, 32, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const Text(
                  "Create New Password",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: secondaryBlue,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Your new password must be different from previously used passwords to ensure maximum security.",
                  style: TextStyle(color: Colors.grey[600], fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 40),

                // Modern Inputs with "Show/Hide" Logic Ready
                _modernInput("New Password", Icons.lock_outline_rounded, primaryGreen),
                _modernInput("Confirm New Password", Icons.lock_reset_rounded, primaryGreen),

                const SizedBox(height: 48),

                // Final Action Button
                _buildActionButton(context, primaryGreen),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modernInput(String label, IconData icon, Color accent) {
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
        obscureText: true,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: accent.withOpacity(0.7), size: 22),
          suffixIcon: Icon(Icons.visibility_off_outlined, color: Colors.grey[400], size: 20),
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

  Widget _buildActionButton(BuildContext context, Color color) {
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
        onPressed: () => context.go('/reset-success'),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: const Text(
          "UPDATE PASSWORD",
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1.2),
        ),
      ),
    );
  }
}