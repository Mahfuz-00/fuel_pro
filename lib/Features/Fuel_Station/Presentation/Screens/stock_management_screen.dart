import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationStockManagementScreen extends StatelessWidget {
  const StationStockManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 1. Recent Inventory Logs
            Text(
              t.translate('recent_shipments').toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.grey,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),

            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  _buildStockTile("CH-8820", "${t.translate('truck')}: DH-992", "5,000 ${t.translate('liters')}", green, t),
                  _buildDivider(),
                  _buildStockTile("CH-8819", "${t.translate('truck')}: DH-412", "4,200 ${t.translate('liters')}", green, t),
                  _buildDivider(),
                  _buildStockTile("CH-8818", "${t.translate('truck')}: DH-771", "5,000 ${t.translate('liters')}", green, t),
                  _buildDivider(),
                  _buildStockTile("CH-8817", "${t.translate('truck')}: DH-002", "3,500 ${t.translate('liters')}", green, t),
                ],
              ),
            ),

            const SizedBox(height: 32),

            /// 2. Secondary Navigation (History)
            Text(
              t.translate('reports_logs').toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.grey,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: _buildHistoryButton(
                    context,
                    t.translate('stock_history'),
                    Icons.inventory_2_rounded,
                    blue,
                    '/station/stock-history', // Added route
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildHistoryButton(
                    context,
                    t.translate('distributions'),
                    Icons.history_edu_rounded,
                    blue,
                    '/station/distribution-history', // Added route
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            /// 3. Primary Action (Add New Inventory)
            Text(
              t.translate('received_fuel').toUpperCase(),
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: Colors.grey,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            _buildMainAction(context, blue, green, t),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildMainAction(BuildContext context, Color blue, Color green, AppLocalizations t) => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(color: green.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))
      ],
    ),
    child: ElevatedButton(
      onPressed: () => context.push('/station/add-received'),
      style: ElevatedButton.styleFrom(
        backgroundColor: green,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 85),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.add_circle_outline_rounded, size: 30),
          SizedBox(height: 4),
          Text(
            t.translate('add_received_fuel').toUpperCase(),
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1),
          ),
        ],
      ),
    ),
  );

  Widget _buildStockTile(String id, String truck, String amount, Color accent,  AppLocalizations t,) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    leading: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: accent.withOpacity(0.1), shape: BoxShape.circle),
      child: Icon(Icons.local_shipping_rounded, color: accent, size: 20),
    ),
    title: Text(id, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
    subtitle: Text(truck, style: const TextStyle(color: Colors.grey, fontSize: 13)),
    trailing: Text(
        "+$amount",
        style: TextStyle(color: accent, fontWeight: FontWeight.w900, fontSize: 16)
    ),
  );

  Widget _buildDivider() => const Divider(height: 1, indent: 70, endIndent: 20, color: Color(0xFFF0F4F8));

  Widget _buildHistoryButton(
      BuildContext context,
      String label,
      IconData icon,
      Color color,
      String route, // New parameter
      ) => OutlinedButton(
    onPressed: () => context.push(route), // Navigation trigger
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 20),
      side: BorderSide(color: color.withOpacity(0.1)),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Colors.white,
      // Add a slight splash color for better feedback
      foregroundColor: color,
    ),
    child: Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    ),
  );
}