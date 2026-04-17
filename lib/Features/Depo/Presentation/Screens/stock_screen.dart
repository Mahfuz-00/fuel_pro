import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StockScreen extends StatelessWidget {
  const StockScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildShipmentHistory(blue, t),
          const SizedBox(height: 24),
          _buildAddShipmentButton(context, blue, t),
          const SizedBox(height: 32),
          _buildStockTrend(blue, green, context, t),
          const SizedBox(height: 32),
          _buildDistributionListPreview(blue, green, context, t),
        ],
      ),
    );
  }

  Widget _buildShipmentHistory(Color blue, AppLocalizations t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t.translate('last_5_shipments').toUpperCase(),
            style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 11,
                letterSpacing: 1.5,
                color: Colors.grey)),
        const SizedBox(height: 12),
        Container(
          height: 160,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 15,
                    offset: const Offset(0, 8))
              ]),
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: 10000,
              barTouchData: BarTouchData(enabled: false),
              titlesData: FlTitlesData(show: false),
              gridData: FlGridData(show: false),
              borderData: FlBorderData(show: false),
              barGroups: [
                BarChartGroupData(x: 0, barRods: [
                  BarChartRodData(
                      toY: 8000,
                      color: blue,
                      width: 16,
                      borderRadius: BorderRadius.circular(4))
                ]),
                BarChartGroupData(x: 1, barRods: [
                  BarChartRodData(
                      toY: 5000,
                      color: blue,
                      width: 16,
                      borderRadius: BorderRadius.circular(4))
                ]),
                BarChartGroupData(x: 2, barRods: [
                  BarChartRodData(
                      toY: 9000,
                      color: blue,
                      width: 16,
                      borderRadius: BorderRadius.circular(4))
                ]),
                BarChartGroupData(x: 3, barRods: [
                  BarChartRodData(
                      toY: 4000,
                      color: blue,
                      width: 16,
                      borderRadius: BorderRadius.circular(4))
                ]),
                BarChartGroupData(x: 4, barRods: [
                  BarChartRodData(
                      toY: 7500,
                      color: blue,
                      width: 16,
                      borderRadius: BorderRadius.circular(4))
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddShipmentButton(BuildContext context, Color blue, AppLocalizations t) {
    return OutlinedButton.icon(
      onPressed: () => context.push('/depo/shipment'),
      icon: const Icon(Icons.add_business_rounded),
      label: Text(t.translate('add_new_shipment').toUpperCase(),
          style: TextStyle(fontWeight: FontWeight.w900)),
      style: OutlinedButton.styleFrom(
        foregroundColor: blue,
        minimumSize: const Size(double.infinity, 60),
        side: BorderSide(color: blue.withOpacity(0.2), width: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildStockTrend(Color blue, Color green, BuildContext context, AppLocalizations t) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(t.translate('stock_trend_7_days').toUpperCase(),
                style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                    letterSpacing: 1.5,
                    color: Colors.grey)),
            TextButton(
                onPressed: () => context.push('/depo/stock-history'),
                child: Text(t.translate('view_all').toUpperCase(),
                    style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                        color: Color(0xFF4BAF48)))),
          ],
        ),
        Container(
          height: 180,
          width: double.infinity,
          padding: const EdgeInsets.only(top: 20, right: 20, left: 10),
          decoration: BoxDecoration(
            color: blue,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                  color: blue.withOpacity(0.2),
                  blurRadius: 15,
                  offset: const Offset(0, 8))
            ],
          ),
          child: LineChart(
            LineChartData(
              gridData: FlGridData(show: false),
              titlesData: FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(0, 3),
                    const FlSpot(1, 1.5),
                    const FlSpot(2, 5),
                    const FlSpot(3, 2.5),
                    const FlSpot(4, 4),
                    const FlSpot(5, 3),
                    const FlSpot(6, 4),
                  ],
                  isCurved: true,
                  color: green,
                  barWidth: 4,
                  dotData: FlDotData(show: false),
                  belowBarData: BarAreaData(
                    show: true,
                    color: green.withOpacity(0.1),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDistributionListPreview(
      Color blue, Color green, BuildContext context, AppLocalizations t) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(t.translate('distribution_log').toUpperCase(),
                style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 11,
                    letterSpacing: 1.5,
                    color: Colors.grey)),
            IconButton(
                onPressed: () => context.push('/depo/distribution-list'),
                icon: const Icon(Icons.arrow_forward_ios_rounded,
                    size: 16, color: Colors.grey)),
          ],
        ),
        ...List.generate(3, (index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
            ),
            child: ListTile(
              onTap: () => context.push('/depo/distribution-details'),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: const CircleAvatar(
                  backgroundColor: Color(0xFFF0F4F8),
                  child: Icon(Icons.local_shipping_rounded, color: Color(0xFF0A4673))),
              title: Text("Truck DH-12${index}0",
                  style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${t.translate('station')}: Airport Terminal 1"),
              trailing: Text("500 ${t.translate('liters')}",
                  style: TextStyle(fontWeight: FontWeight.w900, color: green)),
            ),
          );
        }),
      ],
    );
  }
}