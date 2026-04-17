import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../Core/Constants/user_type.dart';
import '../../../../Core/Utils/app_localizations.dart';

class UserTypeScreen extends StatelessWidget {
  const UserTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    // Using your AppTheme colors
    const primaryGreen = Color(0xFF4BAF48);
    const secondaryBlue = Color(0xFF0A4673);

    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFB), // Slightly tinted off-white
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // 1. Slick Gradient Header
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(32, 80, 32, 100),
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [secondaryBlue, Color(0xFF165A8D)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Subtle Brand Badge
                      Text(
                        t.translate('select_user_type') ?? "Welcome Back",
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        t.translate('select_role_desc') ?? "Choose your operational role to begin",
                        style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.8)),
                      ),
                    ],
                  ),
                ),

                // Decorative Element: Subtle abstract circle
                Positioned(
                  top: -50,
                  right: -50,
                  child: CircleAvatar(radius: 100, backgroundColor: Colors.white.withOpacity(0.03)),
                ),
              ],
            ),
          ),

          // 2. Floating Card List
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildModernCard(
                  context,
                  title: t.translate('depo') ?? "Depo Manager",
                  desc: t.translate('depo_desc'),
                  icon: Icons.local_shipping_rounded,
                  type: UserType.depo,
                  color: primaryGreen,
                ),
                _buildModernCard(
                  context,
                  title: t.translate('fuel_station') ?? "Station Owner",
                  desc: t.translate('fuel_station_desc'),
                  icon: Icons.ev_station_rounded,
                  type: UserType.fuelStation,
                  color: const Color(0xFFF59E0B), // Warm Amber
                ),
                _buildModernCard(
                  context,
                  title: t.translate('vehicle_user') ?? "Vehicle User",
                  desc: t.translate('vehicle_user_desc'),
                  icon: Icons.directions_car_filled_rounded,
                  type: UserType.vehicle,
                  color: secondaryBlue,
                ),
              ]),
            ),
          ),

          // 3. Footer
          SliverFillRemaining(
            hasScrollBody: false,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    t.translate('need_help') ?? "Need help with your account?",
                    style: TextStyle(color: Colors.grey[600], fontSize: 14),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: Text(t.translate('contact_support'), style: TextStyle(color: secondaryBlue, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildModernCard(
      BuildContext context, {
        required String title,
        required String desc,
        required IconData icon,
        required UserType type,
        required Color color,
      }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => context.push('/register', extra: type),
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                // Icon with soft background
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(icon, color: color, size: 30),
                ),
                const SizedBox(width: 20),
                // Text content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1A1C1E),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        desc,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                // Minimalist Arrow
                Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}