import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationDistributionFormScreen extends StatelessWidget {
  const StationDistributionFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const backgroundColor = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 1. Vehicle Summary Card
            _buildVehicleCard(blue, t),

            const SizedBox(height: 32),

            /// 2. Input Section
            Text(
              t.translate('dispense_amount').toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.grey,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),

            _buildFuelInput(blue, t),

            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.info_outline_rounded, size: 14, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  "${t.translate('warning_quota')} 60.00${t.translate('liters')} ${t.translate('quota')}",
                  style: TextStyle(color: Colors.orange, fontSize: 12, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 48),

            /// 3. Primary Action
            _buildSubmitButton(context, blue, t),

            const SizedBox(height: 20),
            Center(
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.translate('cancel_transaction'), style: TextStyle(color: Colors.redAccent)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVehicleCard(Color accent, AppLocalizations t) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(32),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 8))
      ],
    ),
    child: Column(
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 24,
              backgroundColor: Color(0xFFF0F4F8),
              child: Icon(Icons.person_rounded, color: Color(0xFF0A4673)),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.translate('registered_owner'), style: TextStyle(color: Colors.grey, fontSize: 12)),
                const Text("Rahman Karim", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
              ],
            )
          ],
        ),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 20),
          child: Divider(color: Color(0xFFF0F4F8), thickness: 2),
        ),
        _row(t.translate('plate_number'), "DHK-METRO-1234"),
        const SizedBox(height: 12),
        _row(t.translate('vehicle_type'), "Private Sedan"),
        const SizedBox(height: 12),
        _row(t.translate('fuel_quota'), "60.00${t.translate('liters')}", isHighlight: true),
      ],
    ),
  );

  Widget _row(String label, String val, {bool isHighlight = false}) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
      Text(
          val,
          style: TextStyle(
              fontWeight: FontWeight.w900,
              color: isHighlight ? const Color(0xFF4BAF48) : const Color(0xFF0A4673)
          )
      ),
    ],
  );

  Widget _buildFuelInput(Color color, AppLocalizations t) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withOpacity(0.15), width: 2),
    ),
    child: Row(
      children: [
        Expanded(
          child: TextField(
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            decoration: const InputDecoration(
              hintText: "0.00",
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
        ),
        Text(
          t.translate('liters').toUpperCase(),
          style: TextStyle(fontWeight: FontWeight.w900, color: Colors.grey),
        ),
      ],
    ),
  );

  Widget _buildSubmitButton(BuildContext context, Color color, AppLocalizations t) => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: color.withOpacity(0.3), blurRadius: 15, offset: const Offset(0, 8))
      ],
    ),
    child: ElevatedButton(
      onPressed: () => context.push('/station/station-qr'),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 70),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        elevation: 0,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.qr_code_2_rounded),
          SizedBox(width: 12),
          Text(
            t.translate('submit_generate_qr'),
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
        ],
      ),
    ),
  );
}