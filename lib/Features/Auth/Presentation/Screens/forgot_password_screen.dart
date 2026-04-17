import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../Core/Utils/app_localizations.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    const primaryGreen = Color(0xFF4BAF48);
    const secondaryBlue = Color(0xFF0A4673);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Branded Header
          SliverToBoxAdapter(
            child: Container(
              height: 280,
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
              child: Stack(
                children: [
                  // Abstract Background Decoration
                  Positioned(
                    top: -30,
                    right: -30,
                    child: Icon(
                      Icons.lock_reset_rounded,
                      size: 200,
                      color: Colors.white.withOpacity(0.05),
                    ),
                  ),
                  SafeArea(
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
                            "RECOVER\nACCESS",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              height: 1.1,
                              letterSpacing: -1,
                            ),
                          ),
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Input Section
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(32, 40, 32, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Text(
                  t.translate('forgot_password') ?? "Forgot Password?",
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    color: secondaryBlue,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Don't worry! Enter your registered email below and we will send you a verification code.",
                  style: TextStyle(color: Colors.grey[600], fontSize: 15, height: 1.5),
                ),
                const SizedBox(height: 40),

                // Modern Input Field
                _modernInput(t.translate('email'), Icons.alternate_email_rounded, primaryGreen),

                const SizedBox(height: 48),

                // Premium Action Button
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
        onPressed: () => context.go('/forgot-otp'),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "SEND CODE",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 1.2),
            ),
            SizedBox(width: 12),
            Icon(Icons.send_rounded, size: 18),
          ],
        ),
      ),
    );
  }
}