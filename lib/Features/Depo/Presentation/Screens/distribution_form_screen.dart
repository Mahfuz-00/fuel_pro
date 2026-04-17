import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class DistributionFormScreen extends StatelessWidget {
  const DistributionFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(t.translate('truck_details')),
          _buildField(t.translate('driver_name'), Icons.person_outline),
          _buildField(t.translate('driver_phone'), Icons.phone_android_rounded, isPhone: true),
          _buildField(t.translate('truck_plate'), Icons.badge_outlined),
          const SizedBox(height: 24),
          _sectionTitle(t.translate('destination').toUpperCase()),
          _buildField(t.translate('to_fuel_station'), Icons.ev_station_rounded),
          _buildField(t.translate('location'), Icons.location_on_outlined),
          const SizedBox(height: 24),
          _sectionTitle(t.translate('load_amount')),
          _buildField(t.translate('fuel_amount'), Icons.water_drop_outlined, hint: t.translate('max_capacity_hint')),
          const SizedBox(height: 40),
          _buildSubmitButton(context, green, t),
          const SizedBox(height: 30,),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 12, left: 4),
    child: Text(text, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1.5, color: Colors.grey)),
  );

  Widget _buildField(String label, IconData icon, {bool isPhone = false, String? hint}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.black.withOpacity(0.05))),
      child: TextField(
        keyboardType: isPhone ? TextInputType.phone : TextInputType.text,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, size: 20, color: const Color(0xFF0A4673)),
          labelText: label,
          hintText: hint,
          labelStyle: const TextStyle(fontSize: 14, color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
      ),
    );
  }

  void _showSuccess(BuildContext context, AppLocalizations t) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: const Icon(Icons.check_circle_rounded, color: Color(0xFF4BAF48), size: 60),
        title: Text(t.translate('submission_successful')),
        content: Text(t.translate('distribution_recorded')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text(t.translate('ok'), style: TextStyle(color: Colors.grey))),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0A4673), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
            child: Text(t.translate('print_challan'), style: TextStyle(color: Colors.white)),
          )
        ],
      ),
    );
  }

  Widget _buildSubmitButton(BuildContext context, Color green, AppLocalizations t) {
    return ElevatedButton(
      onPressed: () => _showSuccess(context, t),
      style: ElevatedButton.styleFrom(
        backgroundColor: green,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 64),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      child: Text(t.translate('submit_distribution'), style: TextStyle(fontWeight: FontWeight.w900)),
    );
  }
}