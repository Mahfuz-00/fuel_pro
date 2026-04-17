import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class DepoHomeScreen extends StatefulWidget {
  const DepoHomeScreen({super.key});

  @override
  State<DepoHomeScreen> createState() => _DepoHomeScreenState();
}

class _DepoHomeScreenState extends State<DepoHomeScreen> {
  @override
  void initState() {
    super.initState();
    // Simulate one-time manual dialog
    WidgetsBinding.instance.addPostFrameCallback((_) => _showUserManual());
  }

  void _showUserManual() {
    final t = AppLocalizations.of(context);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(t.translate('depo_user_manual_title'), style: TextStyle(fontWeight: FontWeight.w900)),
        content: Text(t.translate('depo_user_manual_desc')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
              child: Text(t.translate('got_it'))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const secondaryBlue = Color(0xFF0A4673);
    const primaryGreen = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          _buildTankVisual(secondaryBlue, primaryGreen, t),
          const SizedBox(height: 24),
          _infoCard(t.translate('distributed_today'), "2,800 L", Icons.local_shipping_rounded, secondaryBlue),
          const SizedBox(height: 32),
          _buildLargeAction(context, primaryGreen, t),
          const SizedBox(height: 32),
          Text(t.translate('quick_stats').toUpperCase(), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1.2, color: Colors.grey)),
          const SizedBox(height: 16),
          _recentActivityItem("Station Alpha", "500 ${t.translate('liters')}", "12:30 PM", primaryGreen),
          _recentActivityItem("Station Beta", "1,200 ${t.translate('liters')}", "10:15 AM", primaryGreen),
        ],
      ),
    );
  }

  Widget _buildTankVisual(Color blue, Color green, AppLocalizations t) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: blue,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Text(t.translate('current_stock'), style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 1)),
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.bottomCenter,
            children: [
              Container(height: 120, width: 80, decoration: BoxDecoration(border: Border.all(color: Colors.white24, width: 2), borderRadius: BorderRadius.circular(12))),
              Container(height: 84, width: 76, decoration: BoxDecoration(color: green, borderRadius: const BorderRadius.vertical(bottom: Radius.circular(10)))),
            ],
          ),
          const SizedBox(height: 16),
          Text("14,200 ${t.translate('liters')}", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
          Text("72% ${t.translate('capacity')}", style: TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }

  Widget _buildLargeAction(BuildContext context, Color green, AppLocalizations t) {
    return InkWell(
      onTap: () => context.push('/depo/distribution'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: green.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: green.withOpacity(0.3))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_circle_outline_rounded, color: green),
            const SizedBox(width: 12),
            Text(t.translate('new_distribution'), style: TextStyle(color: green, fontWeight: FontWeight.w900, letterSpacing: 1)),
          ],
        ),
      ),
    );
  }

  Widget _infoCard(String t, String v, IconData i, Color c) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.black.withOpacity(0.05))),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: c.withOpacity(0.1), child: Icon(i, color: c, size: 20)),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
            Text(v, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: c)),
          ]),
        ],
      ),
    );
  }

  Widget _recentActivityItem(String name, String qty, String time, Color green) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.black12)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ]),
          Text(qty, style: TextStyle(color: green, fontWeight: FontWeight.w900)),
        ],
      ),
    );
  }
}