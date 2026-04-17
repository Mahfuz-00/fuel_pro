import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class FuelStationHomeScreen extends StatelessWidget {
  const FuelStationHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            /// 1. Visual Stock Overview (Fills the visual "void")
            _buildLiveInventorySection(blue, t),

            const SizedBox(height: 24),

            /// 2. Primary Quick Action
            _buildMainActionButton(context, blue, t),

            const SizedBox(height: 32),

            /// 3. Summary Section
            Text(
                t.translate('today_insights').toUpperCase(),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _buildSmallStatCard(t.translate('distributed'), "8,200 ${t.translate('liters')}", Icons.bolt_rounded, green)),
                const SizedBox(width: 12),
                Expanded(child: _buildSmallStatCard(t.translate('transactions'), "142", Icons.receipt_long_rounded, blue)),
              ],
            ),

            const SizedBox(height: 32),

            /// 4. Recent Logs Preview (Adds vertical density)
            Text(
              t.translate('recent_activity').toUpperCase(),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
            ),
            const SizedBox(height: 12),
            _buildActivityItem("DHK-METRO-KA-11", "45${t.translate('liters')}", "2 mins ago"),
            _buildActivityItem("DHK-METRO-GA-42", "12${t.translate('liters')}", "15 mins ago"),
            _buildActivityItem("DHK-METRO-LA-09", "60${t.translate('liters')}", "1 hour ago"),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildLiveInventorySection(Color color, AppLocalizations t) => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(32),
      boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10))],
    ),
    child: Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              height: 80, width: 80,
              child: CircularProgressIndicator(value: 0.75, strokeWidth: 8, color: Colors.white, backgroundColor: Colors.white.withOpacity(0.2)),
            ),
            const Text("75%", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        const SizedBox(width: 24),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.translate('current_stock').toUpperCase(), style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 11, fontWeight: FontWeight.w900, letterSpacing: 1)),
            Text("42,500 ${t.translate('liters')}", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 4),
            Text("${t.translate('capacity')}: 60,000 ${t.translate('liters')}", style: TextStyle(color: Colors.white54, fontSize: 12)),
          ],
        )
      ],
    ),
  );

  Widget _buildMainActionButton(BuildContext context, Color color, AppLocalizations t) => InkWell(
    onTap: () => context.push('/station/scan-user'),
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.1)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 15, offset: const Offset(0, 5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.qr_code_scanner_rounded, size: 28, color: Color(0xFF4BAF48)),
          SizedBox(width: 16),
          Text(t.translate('new_distribution').toUpperCase(), style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: 0.5, color: Color(0xFF0A4673))),
        ],
      ),
    ),
  );

  Widget _buildSmallStatCard(String title, String val, IconData icon, Color color) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.black.withOpacity(0.04)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(height: 12),
        Text(val, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
        Text(title, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
      ],
    ),
  );

  Widget _buildActivityItem(String plate, String amount, String time) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.black.withOpacity(0.02)),
      ),
      child: Row(
        children: [
          const Icon(Icons.history_rounded, size: 18, color: Colors.grey),
          const SizedBox(width: 12),
          Text(plate, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const Spacer(),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF0A4673))),
          const SizedBox(width: 12),
          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    ),
  );
}