import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../Core/Utils/app_localizations.dart';

class ShipmentFormScreen extends StatelessWidget {
  const ShipmentFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    final t = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.translate('shipment_intake').toUpperCase(),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w900,
              color: blue,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            t.translate('shipment_intake_desc'),
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 40),

          _buildField(
            context,
            'fuel_amount_liters',
            Icons.water_drop_rounded,
          ),
          _buildField(
            context,
            'country_of_origin',
            Icons.public_rounded,
          ),

          const Spacer(),

          ElevatedButton(
            onPressed: () => _showSuccessDialog(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: blue,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 64),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              t.translate('record_shipment').toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
          ),

          const SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildField(
      BuildContext context,
      String key,
      IconData icon,
      ) {
    final t = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: TextField(
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: const Color(0xFF0A4673)),
          labelText: t.translate(key),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
        ),
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    final t = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        title: Text(t.translate('stock_updated')),
        content: Text(t.translate('shipment_added_success')),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(t.translate('done')),
          )
        ],
      ),
    );
  }
}