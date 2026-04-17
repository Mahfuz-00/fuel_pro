import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class VehicleScanStationQrScreen extends StatefulWidget {
  const VehicleScanStationQrScreen({super.key});

  @override
  State<VehicleScanStationQrScreen> createState() => _VehicleScanStationQrScreenState();
}

class _VehicleScanStationQrScreenState extends State<VehicleScanStationQrScreen> {

  void _simulateSuccessfulScan() {
    // Simulate a 3-second delay for the camera to "find" the QR
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      _showSuccessDialog();
    });
  }

  void _showSuccessDialog() {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle_rounded, color: green, size: 60),
            ),
            const SizedBox(height: 24),
            Text(
              t.translate('purchase_complete').toUpperCase(),
              style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1, color: blue),
            ),
            const SizedBox(height: 12),
            Text(
              t.translate('purchase_success_desc'),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 13, height: 1.5),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // 1. Close the dialog first
                  Navigator.of(context).pop();

                  // 2. Navigate to the home screen
                  context.go('/vehicle/home');
                }, // Navigate back home
                style: ElevatedButton.styleFrom(
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 0,
                ),
                child: Text(t.translate('ok_got_it').toUpperCase(), style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _simulateSuccessfulScan();
  }

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.white, // Explicitly white background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false, // Removed the cross/back icon as requested
        title: Text(
          t.translate('scan_station_qr').toUpperCase(),
          style: TextStyle(color: blue, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              t.translate('align_station_qr'),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 13, height: 1.5),
            ),
          ),
          const SizedBox(height: 40),

          /// Camera Viewport Area
          Expanded(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: Colors.black, // Only the camera area is black
                borderRadius: BorderRadius.circular(40),
                boxShadow: [
                  BoxShadow(color: blue.withOpacity(0.1), blurRadius: 30, offset: const Offset(0, 10))
                ],
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // The Scan Frame
                  Container(
                    width: 220,
                    height: 220,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white24, width: 2),
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  // Pulse/Corner markers
                  _buildCorners(green),
                  // Simulated scan animation
                  const ScanningLine(color: green),
                ],
              ),
            ),
          ),

          const SizedBox(height: 60),

          /// Footer Branding
          Text(
            t.translate('secure_scan').toUpperCase(),
            style: TextStyle(
              color: Color(0xFFCED4DA),
              fontWeight: FontWeight.w900,
              fontSize: 10,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildCorners(Color color) {
    return SizedBox(
      width: 240,
      height: 240,
      child: Stack(
        children: [
          Positioned(top: 0, left: 0, child: _corner(color, top: true, left: true)),
          Positioned(top: 0, right: 0, child: _corner(color, top: true, left: false)),
          Positioned(bottom: 0, left: 0, child: _corner(color, top: false, left: true)),
          Positioned(bottom: 0, right: 0, child: _corner(color, top: false, left: false)),
        ],
      ),
    );
  }

  Widget _corner(Color color, {required bool top, required bool left}) {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        border: Border(
          top: top ? BorderSide(color: color, width: 5) : BorderSide.none,
          bottom: !top ? BorderSide(color: color, width: 5) : BorderSide.none,
          left: left ? BorderSide(color: color, width: 5) : BorderSide.none,
          right: !left ? BorderSide(color: color, width: 5) : BorderSide.none,
        ),
      ),
    );
  }
}

class ScanningLine extends StatefulWidget {
  final Color color;
  const ScanningLine({super.key, required this.color});

  @override
  State<ScanningLine> createState() => _ScanningLineState();
}

class _ScanningLineState extends State<ScanningLine> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Positioned(
          top: 60 + (100 * _controller.value),
          child: Container(
            width: 180,
            height: 2,
            decoration: BoxDecoration(
              color: widget.color,
              boxShadow: [BoxShadow(color: widget.color.withOpacity(0.6), blurRadius: 12, spreadRadius: 2)],
            ),
          ),
        );
      },
    );
  }
}