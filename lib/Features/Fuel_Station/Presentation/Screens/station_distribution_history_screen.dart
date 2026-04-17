import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class StationDistributionHistoryScreen extends StatefulWidget {
  const StationDistributionHistoryScreen({super.key});

  @override
  State<StationDistributionHistoryScreen> createState() => _StationDistributionHistoryScreenState();
}

class _StationDistributionHistoryScreenState extends State<StationDistributionHistoryScreen> {
  String activeFilter = "Today";

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      body: Column(
        children: [
          /// 1. Search & Filter Section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
            child: Column(
              children: [
                // Search Bar
                TextField(
                  decoration: InputDecoration(
                    hintText: t.translate('search_vehicle_or_id'),
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    filled: true,
                    fillColor: const Color(0xFFF0F4F8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
                const SizedBox(height: 16),

                // Segmented Filter
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      t.translate('today'),
                      t.translate('last_7_days'),
                      t.translate('last_30_days'),
                      t.translate('custom'),
                    ]
                        .map((filter) => _buildFilterChip(filter, blue))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),

          /// 2. Results List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              itemCount: 15,
              itemBuilder: (context, index) => _buildLogCard(context, index, blue),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, Color activeColor) {
    final isSelected = activeFilter == label;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (val) => setState(() => activeFilter = label),
        selectedColor: activeColor,
        backgroundColor: const Color(0xFFF0F4F8),
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
        pressElevation: 0,
        side: BorderSide.none,
      ),
    );
  }

  Widget _buildLogCard(BuildContext context, int index, Color blue) {
    final t = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 6))
        ],
      ),
      child: ListTile(
        onTap: () => context.push('/station/distribution-details'),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFF0F4F8),
          child: Icon(Icons.directions_car_filled_rounded, color: blue, size: 20),
        ),
        title: Text("${t.translate('vehicle')} DHK-122$index", style: const TextStyle(fontWeight: FontWeight.w900)),
        subtitle: const Text("Oct 12, 2026 • 14:45", style: TextStyle(fontSize: 12, color: Colors.grey)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text("45.0 ${t.translate('liters')}", style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF4BAF48), fontSize: 16)),
            Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Colors.black12),
          ],
        ),
      ),
    );
  }
}