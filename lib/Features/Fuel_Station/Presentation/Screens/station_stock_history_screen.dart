import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationStockHistoryScreen extends StatelessWidget {
  const StationStockHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 1. Visual Trend Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.translate('stock_overview'),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF0A4673),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  t.translate('stock_trend').toUpperCase(),
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                    color: Colors.grey,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          Container(
            height: 240,
            width: double.infinity,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.fromLTRB(12, 32, 24, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: [
                BoxShadow(color: blue.withOpacity(0.06), blurRadius: 20, offset: const Offset(0, 10))
              ],
            ),
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 2000),
                titlesData: FlTitlesData(
                  rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 22)),
                ),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [FlSpot(0, 5000), FlSpot(2, 8500), FlSpot(4, 4200), FlSpot(6, 7000)],
                    isCurved: true,
                    color: blue,
                    barWidth: 5,
                    isStrokeCapRound: true,
                    dotData: FlDotData(show: true),
                    belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [blue.withOpacity(0.2), blue.withOpacity(0.0)],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        )
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Text(
                t.translate('daily_breakdown').toUpperCase(),
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
            ),
          ),

          /// 2. Daily Log List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: 7,
              itemBuilder: (context, index) => _buildDailyCard(index, green, blue, t),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyCard(int index, Color green, Color blue, AppLocalizations t) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0F4F8)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: blue.withOpacity(0.05), shape: BoxShape.circle),
            child: Icon(Icons.calendar_today_rounded, size: 18, color: blue),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Oct ${12 - index}, 2026", style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
              Text(t.translate('inventory_balance'), style: TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
          const Spacer(),
          _amountBadge("+5k", green),
          const SizedBox(width: 8),
          _amountBadge("-1.2k", Colors.redAccent),
        ],
      ),
    );
  }

  Widget _amountBadge(String text, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
    child: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 11)),
  );
}