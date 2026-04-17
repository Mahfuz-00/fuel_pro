import 'package:flutter/material.dart';
import '../../../../Core/Utils/app_localizations.dart';

class DistributionDetailsScreen extends StatelessWidget {
  const DistributionDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const green = Color(0xFF4BAF48);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          t.translate('transaction_details').toUpperCase(),
          style: const TextStyle(
            color: blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 30,
                      offset: const Offset(0, 10),
                    )
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: blue.withOpacity(0.05),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.receipt_long_rounded,
                        size: 48,
                        color: blue,
                      ),
                    ),
                    const SizedBox(height: 20),
          
                    Text(
                      t.translate('distribution_summary'),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        color: blue,
                      ),
                    ),
          
                    const SizedBox(height: 8),
          
                    Text(
                      "${t.translate('ref_id')}: #FPL-2026-0092",
                      style: TextStyle(
                        color: Colors.grey[400],
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
          
                    const Divider(height: 48, thickness: 1),
          
                    _detailRow(context, 'driver_name', 'John Doe'),
                    _detailRow(context, 'driver_contact', '+1 882 990 11'),
                    _detailRow(context, 'truck_plate', 'DH-1229'),
                    _detailRow(context, 'fuel_station', 'Airport Terminal 1'),
                    _detailRow(context, 'location', 'Queens, NY'),
          
                    const Divider(height: 48, thickness: 1),
          
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          t.translate('quantity'),
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "1,200 L",
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            color: green,
                            fontSize: 24,
                          ),
                        ),
                      ],
                    ),
          
                    const SizedBox(height: 8),
          
                    _detailRow(context, 'timestamp', 'Oct 12, 2026 - 09:45 AM'),
                  ],
                ),
              ),
          
              const SizedBox(height: 10,),
          
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(t.translate('sending_to_printer')),
                    ),
                  );
                },
                icon: const Icon(Icons.print_rounded),
                label: Text(
                  t.translate('print_challan').toUpperCase(),
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 64),
                  backgroundColor: blue,
                  foregroundColor: Colors.white,
                  elevation: 10,
                  shadowColor: blue.withOpacity(0.4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
          
              const SizedBox(height: 90),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(BuildContext context, String key, String value) {
    final t = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            t.translate(key),
            style: TextStyle(
              color: Colors.grey[600],
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF0A4673),
            ),
          ),
        ],
      ),
    );
  }
}