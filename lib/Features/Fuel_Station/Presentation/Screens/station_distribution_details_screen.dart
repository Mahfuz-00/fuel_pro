import 'package:flutter/material.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationDistributionDetailScreen extends StatelessWidget {
  const StationDistributionDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const isUsed = true;
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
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
                  Text(
                    t.translate('transaction_qr').toUpperCase(),
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.5),
                  ),
                  const SizedBox(height: 24),

                  /// QR Area with High-Visibility Overlay
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xFFF0F4F8)),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Opacity(
                          opacity: isUsed ? 0.1 : 1.0,
                          child: const Icon(Icons.qr_code_2_rounded, size: 180, color: blue),
                        ),
                      ),
                      if (isUsed)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(color: Colors.redAccent, borderRadius: BorderRadius.circular(12)),
                          child: Text(t.translate('expired_used'), style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)),
                        ),
                    ],
                  ),

                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Divider(color: Color(0xFFF0F4F8), thickness: 2),
                  ),

                  /// Detail Rows
                  _buildDetailRow(t.translate('vehicle_owner'), "Rahman Karim"),
                  _buildDetailRow(t.translate('engine_number'), "E-99288120"),
                  _buildDetailRow(t.translate('fuel_amount'), "45.00 ${t.translate('liters')}", isBold: true),
                  _buildDetailRow(t.translate('date_time'), "Oct 12, 2026 • 14:45"),

                  const SizedBox(height: 24),

                  // Status Badge
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: BoxDecoration(
                      color: isUsed ? const Color(0xFF4BAF48).withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      isUsed ? t.translate('dispensed_successfully') : t.translate('pending_dispensation'),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: isUsed ? const Color(0xFF4BAF48) : Colors.orange,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String val, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500)),
          Text(
              val,
              style: TextStyle(
                fontWeight: isBold ? FontWeight.w900 : FontWeight.w700,
                color: const Color(0xFF0A4673),
                fontSize: isBold ? 16 : 14,
              )
          ),
        ],
      ),
    );
  }
}