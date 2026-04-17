import 'package:flutter/material.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationAddReceivedFuelScreen extends StatelessWidget {
  const StationAddReceivedFuelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const backgroundColor = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 1. Form Header
            Text(
              t.translate('shipment_details').toUpperCase(),
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  color: Colors.grey,
                  letterSpacing: 1.2
              ),
            ),
            const SizedBox(height: 16),

            /// 2. Input Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 20,
                      offset: const Offset(0, 10)
                  )
                ],
              ),
              child: Column(
                children: [
                  _buildModernField(
                      label: t.translate('challan_number'),
                      hint: "e.g. CH-8820",
                      icon: Icons.receipt_long_rounded,
                      color: blue
                  ),
                  const Divider(height: 32, color: Color(0xFFF0F4F8)),
                  _buildModernField(
                      label: t.translate('truck_number'),
                      hint: "e.g. DH-992",
                      icon: Icons.local_shipping_rounded,
                      color: blue
                  ),
                  const Divider(height: 32, color: Color(0xFFF0F4F8)),
                  _buildModernField(
                      label: t.translate('amount_liters'),
                      hint: "0.00",
                      icon: Icons.opacity_rounded,
                      color: green,
                      isNumeric: true
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            /// 3. Submit Button
            _buildSubmitButton(context, green),

            const SizedBox(height: 20),
            Center(
              child: Text(
                t.translate('verify_note'),                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.5),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernField({
    required String label,
    required String hint,
    required IconData icon,
    required Color color,
    bool isNumeric = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
            label,
            style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 11)
        ),
        TextField(
          keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.withOpacity(0.3)),
            border: InputBorder.none,
            icon: Icon(icon, color: color, size: 22),
            contentPadding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton(BuildContext context, Color color) {
    final t = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
        ],
      ),
      child: ElevatedButton(
        onPressed: () => _showConfirmation(context),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 70),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
          elevation: 0,
        ),
        child: Text(
          t.translate('submit_to_depo').toUpperCase(),
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 1),
        ),
      ),
    );
  }

  void _showConfirmation(BuildContext context) {
    final t = AppLocalizations.of(context);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (c) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Icon(Icons.cloud_upload_rounded, color: Color(0xFF0A4673), size: 50),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.translate('confirm_shipment'), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
            SizedBox(height: 12),
            Text(
              t.translate('confirm_shipment_desc'),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text(t.translate('cancel'), style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(c);
              Navigator.pop(context); // Go back to stock screen
            },
            child: Text(t.translate('confirm'), style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF4BAF48))),
          ),
        ],
      ),
    );
  }
}