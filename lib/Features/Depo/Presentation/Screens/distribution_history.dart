import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AllDistributionScreen extends StatelessWidget {
  const AllDistributionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
        itemCount: 15,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10)],
          ),
          child: ListTile(
            onTap: () => context.push('/depo/distribution-details'),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16), side: BorderSide(color: Colors.black.withOpacity(0.05))),
            leading: const CircleAvatar(
              backgroundColor: Color(0xFFF0F4F8),
              child: Icon(Icons.local_shipping_rounded, color: blue, size: 20),
            ),
            title: Text("Truck DH-12${index}0", style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text("Oct 12, 2026 • 14:30"),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
          ),
        ),
      ),
    );
  }
}