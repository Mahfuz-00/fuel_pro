import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';

class VehicleFuelDetailsScreen extends StatelessWidget {
  final String id;
  const VehicleFuelDetailsScreen({super.key, required this.id});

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
          t.translate('transaction_details').toUpperCase(),
          style: TextStyle(color: blue, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1.2),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 100),
        child: Column(
          children: [
            /// 1. The Stylized Receipt Card
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(color: blue.withOpacity(0.06), blurRadius: 30, offset: const Offset(0, 10))
                ],
              ),
              child: Column(
                children: [
                  // Receipt Header
                  Container(
                    padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.check_circle_rounded, color: green, size: 64),
                        const SizedBox(height: 16),
                        Text(t.translate('transaction_successful').toUpperCase(),
                            style: TextStyle(fontWeight: FontWeight.w900, color: green, letterSpacing: 1, fontSize: 12)),
                        const SizedBox(height: 8),
                        Text("${t.translate('station_id')}: #FP-882$id",
                            style: TextStyle(color: blue.withOpacity(0.5), fontWeight: FontWeight.bold, fontSize: 13)),
                      ],
                    ),
                  ),

                  // Receipt Body
                  Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        _receiptRow(t.translate('fuel_station'), "City Center Station", blue),
                        _receiptRow(t.translate('fuel_volume'), "45.00${t.translate('liters')}", blue),
                        _receiptRow(t.translate('total_cost'), "5,400.00 BDT", blue, isBold: true),
                        _receiptRow(t.translate('payment_method'), t.translate('company_wallet'), blue),
                        const Divider(height: 48, thickness: 1.5, color: Color(0xFFF0F4F8)),
                        _receiptRow(t.translate('date_time'), "Oct 12, 2026 • 15:30", blue),
                        _receiptRow(t.translate('next_refill'), "Oct 19, 2026", green, isBold: true),

                        const SizedBox(height: 40),

                        /// Verification Barcode
                        Opacity(
                          opacity: 0.7,
                          child: Column(
                            children: [
                              Container(
                                height: 60,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  image: const DecorationImage(
                                    image: NetworkImage('https://api.placeholder.com/barcode'), // Replace with actual barcode widget
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(t.translate('verified_by_system').toUpperCase(),
                                  style: TextStyle(color: Colors.grey, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      /// 2. Download/Share Action
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        width: double.infinity,
        child: FloatingActionButton.extended(
          onPressed: () {},
          backgroundColor: blue,
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          icon: const Icon(Icons.file_download_outlined, color: Colors.white),
          label: Text(t.translate('download_receipt').toUpperCase(), style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
        ),
      ),
    );
  }

  Widget _receiptRow(String label, String val, Color blue, {bool isBold = false}) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 13)),
        Text(val,
            style: TextStyle(
                fontWeight: isBold ? FontWeight.w900 : FontWeight.w700,
                color: isBold ? blue : const Color(0xFF1A1C1E),
                fontSize: 14)),
      ],
    ),
  );
}