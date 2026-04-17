import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationUserScannerScreen extends StatefulWidget {
  const StationUserScannerScreen({super.key});

  @override
  State<StationUserScannerScreen> createState() => _StationUserScannerScreenState();
}

class _StationUserScannerScreenState extends State<StationUserScannerScreen> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const surfaceWhite = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surfaceWhite,
      body: Column(
        children: [
          // 1. The Dark Scanner Viewport (Confined area)
          Container(
            height: 550, // Fixed height for the "Camera" look
            width: double.infinity,
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(color: blue.withOpacity(0.1), blurRadius: 20, offset: const Offset(0, 10))
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Subtle Gradient to mimic camera depth
                  Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        colors: [blue.withOpacity(0.2), Colors.black],
                        radius: 1.2,
                      ),
                    ),
                  ),

                  // The Scan Frame
                  _buildScanFrame(blue),

                  // Instruction Text inside the black area
                  Positioned(
                    bottom: 30,
                    child: Text(
                      t.translate('scan_align_qr'),
                      style: TextStyle(color: Colors.white60, fontSize: 13, letterSpacing: 0.5),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Spacer(),

          // 2. Action Area (Clean White Background)
          Padding(
            padding: const EdgeInsets.fromLTRB(30, 0, 30, 40),
            child: Column(
              children: [
                Text(
                  t.translate('scan_trouble'),
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 16),
                _buildSimulateButton(context, blue),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScanFrame(Color accent) {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Viewfinder Corners
        Container(
          width: 240,
          height: 240,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white12, width: 1),
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        // Animated Laser Line
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Positioned(
              top: _animationController.value * 210 + 15,
              left: 30,
              right: 30,
              child: Container(
                height: 2,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(color: Colors.cyanAccent.withOpacity(0.4), blurRadius: 8, spreadRadius: 1)
                  ],
                  gradient: const LinearGradient(
                    colors: [Colors.transparent, Colors.cyanAccent, Colors.transparent],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSimulateButton(BuildContext context, Color color) {
    final t = AppLocalizations.of(context);

    return InkWell(
      onTap: () => _showEligibilityCheck(context),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 24),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(color: color.withOpacity(0.2), blurRadius: 12, offset: const Offset(0, 6))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 22),
            SizedBox(width: 12),
            Text(
              t.translate('simulate_scan'),
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 0.5),
            ),
          ],
        ),
      ),
    );
  }

  void _showEligibilityCheck(BuildContext context) {
    final t = AppLocalizations.of(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: Column(
          children: [
            Icon(Icons.verified_user_rounded, color: Color(0xFF4BAF48), size: 50),
            SizedBox(height: 12),
            Text(t.translate('verified'), style: TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
        content: Text(
          "Vehicle DHK-METRO-KA-11 is ${t.translate('vehicle_eligible')}.\n ${t.translate('remaining_quota')}: 45.00 ${t.translate('liters')}.",
          textAlign: TextAlign.center,
        ),
        actions: [
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.pop(c);
                context.push('/station/distribution-form');
              },
              child: Text(t.translate('proceed'), style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF0A4673))),
            ),
          )
        ],
      ),
    );
  }
}