import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AllStockHistoryScreen extends StatelessWidget {
  const AllStockHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);

    return Column(
      children: [
        // 1. Graph Header
        Container(
          height: 200,
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.fromLTRB(10, 24, 24, 10),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15)]
          ),
          child: LineChart(
            LineChartData(
              gridData: FlGridData(show: true, drawVerticalLine: false, horizontalInterval: 2000),
              titlesData: FlTitlesData(
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, reservedSize: 22)),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: const [FlSpot(0, 4000), FlSpot(2, 6000), FlSpot(4, 5000), FlSpot(6, 8000)],
                  isCurved: true,
                  color: blue,
                  barWidth: 4,
                  isStrokeCapRound: true,
                  dotData: FlDotData(show: true),
                  belowBarData: BarAreaData(show: true, color: blue.withOpacity(0.05)),
                ),
              ],
            ),
          ),
        ),

        // 2. Filters
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Row(
            children: [7, 14, 30, 60, 90, 120].map((days) => Container(
              margin: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text("$days Days"),
                selected: days == 7,
                onSelected: (val) {},
                selectedColor: blue,
                labelStyle: TextStyle(color: days == 7 ? Colors.white : blue, fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            )).toList(),
          ),
        ),

        // 3. List
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: 10,
            itemBuilder: (context, index) => Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.black.withOpacity(0.05)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Batch #882${index}", style: const TextStyle(fontWeight: FontWeight.bold)),
                        const Text("Origin: UAE", style: TextStyle(color: Colors.grey, fontSize: 12))
                      ]
                  ),
                  const Text("+5,000 L", style: TextStyle(color: green, fontWeight: FontWeight.w900, fontSize: 16)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}