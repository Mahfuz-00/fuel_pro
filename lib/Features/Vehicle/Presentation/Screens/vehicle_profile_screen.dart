import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';
import '../../../../Core/Widgets/language_toggle_widget.dart';
import '../../../../Core/Widgets/logout_confirmation_dialog.dart';

class VehicleUserProfileScreen extends StatelessWidget {
  const VehicleUserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surface,
      body: Column(
        children: [
          /// 1. Branded Profile Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 80, 24, 40),
            decoration: const BoxDecoration(
              color: blue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(40),
                bottomRight: Radius.circular(40),
              ),
            ),
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    const CircleAvatar(
                      radius: 54,
                      backgroundColor: Colors.white24,
                      child: CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.person_rounded, size: 50, color: blue),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(color: Color(0xFF4BAF48), shape: BoxShape.circle),
                      child: const Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                const Text(
                  "Rahman Karim",
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  "Vehicle ID: DHK-122-892",
                  style: TextStyle(color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w600, letterSpacing: 0.5),
                ),
              ],
            ),
          ),

          /// 2. Menu Sections
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                 Text(
                   t.translate('account_settings').toUpperCase(),
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
                ),
                const SizedBox(height: 16),
                _buildMenuContainer([
                  _profileTile(Icons.person_outline_rounded, t.translate('personal_info'), "Next change in 12 days", Colors.grey, blue),
                  _divider(),
                  _profileTile(Icons.local_gas_station_outlined, t.translate('refuel_policy'), "View your quota details", blue, blue),
                  _divider(),
                  _profileTile(Icons.security_rounded, t.translate('security_pin'), "Manage your access", blue, blue),
                ]),

                const SizedBox(height: 32),
                Text(
                  t.translate('support_info').toUpperCase(),
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
                ),
                const SizedBox(height: 16),
                _buildMenuContainer([
                  _profileTile(Icons.help_outline_rounded, t.translate('help_center'), "FAQs and support", blue, blue),
                  _divider(),
                  _profileTile(Icons.info_outline_rounded, t.translate('app_version'), "v2.0.4-build.82", Colors.grey, blue),
                ]),

                const SizedBox(height: 32),


                /// 3. Settings - Updated to Toggle
                _sectionLabel(t.translate('app_language').toUpperCase()),
                const LanguageToggleWidget(),

                const SizedBox(height: 40),

                /// 4. Logout Action
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 8),
                        child: OutlinedButton.icon(
                          onPressed: () => _showLogoutConfirmation(context),
                          icon: const Icon(Icons.logout_rounded, size: 20),
                          label: Text(
                            t.translate('logout').toUpperCase(),
                            style: TextStyle(
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.redAccent,
                            side: BorderSide(color: Colors.redAccent.withOpacity(0.5), width: 1.5),
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) => Align(
    alignment: Alignment.centerLeft,
    child: Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 12),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
          color: Colors.black38,
        ),
      ),
    ),
  );

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const LogoutConfirmationDialog(),
    );
  }

  Widget _buildMenuContainer(List<Widget> children) => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(28),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 20, offset: const Offset(0, 10))
      ],
    ),
    child: Column(children: children),
  );

  Widget _divider() => const Divider(height: 1, indent: 60, endIndent: 20, color: Color(0xFFF0F4F8));

  Widget _profileTile(IconData icon, String title, String sub, Color subColor, Color iconColor) => ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
    leading: Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: iconColor.withOpacity(0.05), shape: BoxShape.circle),
      child: Icon(icon, color: iconColor, size: 22),
    ),
    title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: Color(0xFF1A1C1E))),
    subtitle: Text(sub, style: TextStyle(fontSize: 12, color: subColor, fontWeight: FontWeight.w500)),
    trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.black12),
  );
}