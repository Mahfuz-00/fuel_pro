import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class VehicleGeneratePurchaseQrScreen extends StatefulWidget {
  const VehicleGeneratePurchaseQrScreen({super.key});

  @override
  State<VehicleGeneratePurchaseQrScreen> createState() => _VehicleGeneratePurchaseQrScreenState();
}

class _VehicleGeneratePurchaseQrScreenState extends State<VehicleGeneratePurchaseQrScreen> {
  @override
  void initState() {
    super.initState();
    // SIMULATION: After 5 seconds, the station "accepts" the QR
    // and we move to the Scan Station QR screen.
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted) {
        context.push('/vehicle/purchase/scan-station');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
          onPressed: () => context.pop(),
        ),
        title: Text(t.translate('purchase_token'),
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            /// Header Status Info
            const Icon(Icons.verified_user_rounded, color: green, size: 32),
            const SizedBox(height: 12),
            Text(
              t.translate('token_generated').toUpperCase(),
              style: TextStyle(
                  color: green,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                  fontSize: 12
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.translate('present_to_attendant'),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.w500),
            ),

            const SizedBox(height: 48),

            /// The Animated QR Container
            _buildAnimatedQR(blue, t),

            const SizedBox(height: 48),

            /// Real-time Status Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10)],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2.5, color: blue)
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(t.translate('waiting_for_station').toUpperCase(),
                          style: TextStyle(fontWeight: FontWeight.w900, fontSize: 11, color: blue)
                      ),
                      Text("${t.translate('estimated_wait')}: < 30s",
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 11, fontWeight: FontWeight.bold)
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const Spacer(),

            /// Security Note
            Text(
              t.translate('security_note'),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black26, fontSize: 10, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedQR(Color blue, AppLocalizations t) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Outer Glow/Pulse
        Container(
          width: 300,
          height: 300,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(
              colors: [blue.withOpacity(0.08), Colors.transparent],
            ),
          ),
        ),
        // The QR Card
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                  color: blue.withOpacity(0.12),
                  blurRadius: 40,
                  offset: const Offset(0, 20)
              )
            ],
            border: Border.all(color: const Color(0xFFF0F4F8), width: 1.5),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.qr_code_2_rounded, size: 200, color: Colors.blue),
              const SizedBox(height: 20),
              // Expiration Timer Bar
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.history_toggle_off_rounded, size: 14, color: Colors.grey),
                  const SizedBox(width: 6),
                  Text("${t.translate('expires_in')} 04:59",
                      style: TextStyle(
                          color: Colors.grey.shade700,
                          fontWeight: FontWeight.w900,
                          fontSize: 11,
                          letterSpacing: 0.5
                      )
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}