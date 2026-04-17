import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class VehicleUserHomeScreen extends StatelessWidget {
  const VehicleUserHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    const surface = Color(0xFFFBFDFB);
    bool isEligible = true; // Business logic toggle
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 1. Interactive Stylized Map Header
            Stack(
              children: [
                Container(
                  height: 340,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFFE8EBF3),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                    child: Stack(
                      children: [
                        // Custom Stylized Grid Map
                        CustomPaint(
                          size: Size.infinite,
                          painter: MapGridPainter(),
                        ),
                        // Pulse Animation for current location
                        const Center(child: LocationPulse(color: blue)),
                      ],
                    ),
                  ),
                ),
                // Floating Station Info Card
                Positioned(
                  bottom: 24,
                  left: 20,
                  right: 20,
                  child: _buildStatusCard(context, blue, t),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// 2. Quota Usage Tracker
                  Text(
                    t.translate('weekly_quota_usage').toUpperCase(),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      color: Colors.grey,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildQuotaProgress(blue, green, t),

                  const SizedBox(height: 32),

                  /// 3. Primary Action
                  if (isEligible)
                    _buildPurchaseButton(context, green, t)
                  else
                    _buildIneligibleBanner(t),

                  const SizedBox(height: 40),

                  /// 4. Recent Activity Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        t.translate('recent_activity').toUpperCase(),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          color: Colors.grey,
                          letterSpacing: 1.2,
                        ),
                      ),
                      TextButton(
                        onPressed: () => context.push('/vehicle/fuel-history'),
                        style: TextButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          t.translate('view_all'),
                          style: TextStyle(color: blue, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// 5. Activity List
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))
                      ],
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: 3,
                      separatorBuilder: (context, index) => const Divider(
                        height: 1,
                        indent: 70,
                        endIndent: 20,
                        color: Color(0xFFF0F4F8),
                      ),
                      itemBuilder: (context, index) => _buildActivityTile(index, blue, green),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, Color blue, AppLocalizations t) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(color: blue.withOpacity(0.12), blurRadius: 30, offset: const Offset(0, 10))
      ],
    ),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: blue.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.history_rounded, color: Colors.blue, size: 22),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.translate('last_refill'), style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w900)),
            SizedBox(height: 2),
            Text(formatDateTime(context, DateTime.now()), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Color(0xFF1A1C1E))),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("45.0${t.translate('liters')}", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: Colors.blue)),
            Text("City Center Station", style: TextStyle(color: Colors.black38, fontSize: 10, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    ),
  );

  Widget _buildQuotaProgress(Color blue, Color green, AppLocalizations t) => Container(
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      border: Border.all(color: const Color(0xFFF0F4F8)),
    ),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(t.translate('weekly_limit'), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 14, color: Colors.blue)),
            RichText(
              text: TextSpan(
                style: const TextStyle(fontSize: 14, color: Colors.black),
                children: [
                  TextSpan(text: "65.5 ${t.translate('liters')}", style: TextStyle(fontWeight: FontWeight.w900, color: green)),
                  TextSpan(text: " / 100${t.translate('liters')}", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: 0.65,
            minHeight: 12,
            backgroundColor: const Color(0xFFF0F4F8),
            valueColor: AlwaysStoppedAnimation<Color>(green),
          ),
        ),
      ],
    ),
  );

  Widget _buildPurchaseButton(BuildContext context, Color green, AppLocalizations t) => Container(
    decoration: BoxDecoration(
      boxShadow: [
        BoxShadow(color: green.withOpacity(0.3), blurRadius: 25, offset: const Offset(0, 10))
      ],
    ),
    child: ElevatedButton.icon(
      onPressed: () => context.push('/vehicle/purchase/generate-qr'),
      icon: const Icon(Icons.qr_code_scanner_rounded, size: 22),
      label: Text(t.translate('generate_purchase_qr').toUpperCase(), style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
      style: ElevatedButton.styleFrom(
        backgroundColor: green,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 75),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 0,
      ),
    ),
  );

  Widget _buildActivityTile(int index, Color blue, Color green) => ListTile(
    onTap: () {},
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    leading: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: blue.withOpacity(0.05), shape: BoxShape.circle),
      child: Icon(Icons.local_gas_station_rounded, color: blue, size: 20),
    ),
    title: const Text("City Center Station", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
    subtitle: const Text("45.0 L • Oct 12, 2026", style: TextStyle(fontSize: 12, color: Colors.grey)),
    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.black12),
  );

  String formatDateTime(BuildContext context, DateTime dateTime) {
    final t = AppLocalizations.of(context);
    final now = DateTime.now();

    final isToday =
        dateTime.year == now.year &&
            dateTime.month == now.month &&
            dateTime.day == now.day;

    final yesterday = now.subtract(const Duration(days: 1));
    final isYesterday =
        dateTime.year == yesterday.year &&
            dateTime.month == yesterday.month &&
            dateTime.day == yesterday.day;

    String time =
    TimeOfDay.fromDateTime(dateTime).format(context);

    if (isToday) {
      return "${t.translate('today')}, $time";
    } else if (isYesterday) {
      return "${t.translate('yesterday')}, $time";
    } else {
      return "${_formatMonth(dateTime)} ${dateTime.day}, ${dateTime.year} • $time";
    }
  }

  String _formatMonth(DateTime date) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"
    ];
    return months[date.month - 1];
  }

  Widget _buildIneligibleBanner(AppLocalizations t) {
    const orange = Color(0xFFF59E0B);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: orange.withOpacity(0.08),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: orange.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.lock_clock_rounded, color: orange, size: 28),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.translate('quota_limit_reached'), style: TextStyle(color: orange, fontWeight: FontWeight.w900, fontSize: 13)),
                    Text(t.translate('next_refill_available'), style: TextStyle(color: Colors.black54, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Text("3d 12h", style: TextStyle(color: orange, fontWeight: FontWeight.w900, fontSize: 14)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Stylized Map Painter for a high-tech "Fuel Pro" look
class MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.05)
      ..strokeWidth = 1.5;

    // Draw horizontal grid lines
    for (double i = 0; i < size.height; i += 40) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
    // Draw vertical grid lines
    for (double i = 0; i < size.width; i += 40) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    // Draw stylized "Roads"
    final roadPaint = Paint()
      ..color = Colors.white.withOpacity(0.6)
      ..strokeWidth = 12
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(Offset(0, size.height * 0.4), Offset(size.width, size.height * 0.6), roadPaint);
    canvas.drawLine(Offset(size.width * 0.3, 0), Offset(size.width * 0.7, size.height), roadPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Animated Pulse for current location
class LocationPulse extends StatefulWidget {
  final Color color;
  const LocationPulse({super.key, required this.color});

  @override
  State<LocationPulse> createState() => _LocationPulseState();
}

class _LocationPulseState extends State<LocationPulse> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 80 * _controller.value,
              height: 80 * _controller.value,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color.withOpacity(1 - _controller.value),
              ),
            ),
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: widget.color,
                border: Border.all(color: Colors.white, width: 3),
              ),
            ),
          ],
        );
      },
    );
  }
}