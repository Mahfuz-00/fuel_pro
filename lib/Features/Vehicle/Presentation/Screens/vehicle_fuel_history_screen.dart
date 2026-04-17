import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class VehicleFuelHistoryScreen extends StatelessWidget {
  const VehicleFuelHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(
        backgroundColor: surface,
        elevation: 0,
        centerTitle: true,
        title: Text(
          t.translate('fuel_history').toUpperCase(),
          style: TextStyle(color: blue, fontWeight: FontWeight.w900, fontSize: 16, letterSpacing: 1.2),
        ),
      ),
      body: Column(
        children: [
          /// 1. Monthly Summary Header
          _buildMonthlySummary(blue, green, t),

          /// 2. History List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              itemCount: 10,
              itemBuilder: (context, index) => _buildHistoryCard(context, index, blue, green, t),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlySummary(Color blue, Color green, AppLocalizations t) => Container(
    margin: const EdgeInsets.all(24),
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: blue,
      borderRadius: BorderRadius.circular(32),
      boxShadow: [
        BoxShadow(color: blue.withOpacity(0.2), blurRadius: 20, offset: const Offset(0, 10))
      ],
    ),
    child: Row(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(t.translate('total_this_month').toUpperCase(),
                style: TextStyle(color: Colors.white70, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1)),
            SizedBox(height: 8),
            Text("245.50${t.translate('liters')}",
                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
          ],
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.show_chart_rounded, color: Colors.white, size: 28),
        ),
      ],
    ),
  );

  Widget _buildHistoryCard(BuildContext context, int index, Color blue, Color green, AppLocalizations t) {
    // Alternating status for UI demonstration
    final isCompleted = index % 3 != 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F4F8)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 15, offset: const Offset(0, 5))
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () => context.push('/vehicle/fuel-details/$index'),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                /// Icon and Title Group
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: blue.withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.local_gas_station_rounded, color: blue, size: 22),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${t.translate('transaction')} #882$index",
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Color(0xFF1A1C1E)),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Oct 12, 2026 • City Center",
                        style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ),

                /// Status and Amount Group
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      "45.0 ${t.translate('liters')}",
                      style: TextStyle(color: isCompleted ? green : blue, fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    const SizedBox(height: 6),
                    _buildStatusChip(isCompleted, green, blue, t),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatusChip(bool isCompleted, Color green, Color blue, AppLocalizations t) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: (isCompleted ? green : blue).withOpacity(0.1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      isCompleted ? t.translate('completed').toUpperCase() : t.translate('pending').toUpperCase(),
      style: TextStyle(
        color: isCompleted ? green : blue,
        fontWeight: FontWeight.w900,
        fontSize: 9,
        letterSpacing: 0.5,
      ),
    ),
  );
}