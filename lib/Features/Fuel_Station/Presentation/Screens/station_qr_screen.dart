import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationQrScreen extends StatelessWidget {
  const StationQrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      appBar: AppBar(
        title: Text(t.translate('authorize_fueling'), style: TextStyle(fontSize: 32),),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: blue,
        automaticallyImplyLeading: false, // Prevents accidental back-navigation during QR phase
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          children: [
            const SizedBox(height: 20),

            /// 1. The Instruction Label
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: blue.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                t.translate('vehicle_user_scans').toUpperCase(),
                style: TextStyle(color: blue, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1.5),
              ),
            ),

            const SizedBox(height: 32),

            /// 2. The QR Receipt Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 30, offset: const Offset(0, 15))
                ],
              ),
              child: Column(
                children: [
                  // QR code with a subtle border
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.black.withOpacity(0.05), width: 1),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(Icons.qr_code_2_rounded, size: 220, color: blue),
                  ),

                  const SizedBox(height: 32),

                  // Transaction Summary inside the card
                  Text(t.translate('transaction_amount'), style: TextStyle(color: Colors.grey, fontSize: 13)),
                  const Text("45.00 L", style: TextStyle(color: green, fontSize: 36, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  const Text("DHK-METRO-1234", style: TextStyle(color: blue, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const SizedBox(height: 48),

            /// 3. Completion Button
            _buildCompleteButton(context, blue, t),

            const SizedBox(height: 20),
            TextButton(
              onPressed: () => context.pop(),
              child: Text(t.translate('edit_amount'), style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCompleteButton(BuildContext context, Color color, AppLocalizations t) => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: color.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
      ],
    ),
    child: ElevatedButton(
      onPressed: () => _showSuccessAndExit(context, t),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 70),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        elevation: 0,
      ),
      child: Text(
        t.translate('complete_transaction').toUpperCase(),
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 1),
      ),
    ),
  );

  void _showSuccessAndExit(BuildContext context, AppLocalizations t) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 20),
            Icon(Icons.check_circle_rounded, color: Color(0xFF4BAF48), size: 70),
            SizedBox(height: 24),
            Text(t.translate('confirmed'), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 22)),
            SizedBox(height: 8),
            Text(t.translate('inventory_updated'), textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 20),
          ],
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(c);
                context.go('/station/home'); // Reset to home
              },
              child: Text(t.translate('back_to_dashboard'), style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF0A4673))),
            ),
          )
        ],
      ),
    );
  }
}