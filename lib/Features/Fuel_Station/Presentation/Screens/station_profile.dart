import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';
import '../../../../Core/Widgets/logout_confirmation_dialog.dart';
import '../../../Common/Language/Bloc/language_bloc.dart';

class StationProfileScreen extends StatefulWidget {
  const StationProfileScreen({super.key});

  @override
  State<StationProfileScreen> createState() => _StationProfileScreenState();
}

class _StationProfileScreenState extends State<StationProfileScreen> {

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const surface = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return Scaffold(
      backgroundColor: surface,
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 1. Premium Profile Header
            _buildHeader(blue, t),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  Text(
                    t.translate('station_settings').toUpperCase(),
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
                  ),
                  const SizedBox(height: 16),

                  /// 2. Settings Card
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))
                      ],
                    ),
                    child: Column(
                      children: [
                        _buildSettingTile(
                          icon: Icons.edit_note_rounded,
                          title: t.translate('station_name'),
                          subtitle: "City Center Station",
                          trailing: Text(t.translate('eligible'), style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
                          color: blue,
                        ),
                        const Divider(height: 1, indent: 70, color: Color(0xFFF0F4F8)),
                        _buildLanguageSelector(blue, t, isEnglish),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),
                  Text(
                    t.translate('security_support').toUpperCase(),
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.grey, letterSpacing: 1.2),
                  ),
                  const SizedBox(height: 16),

                  /// 3. Secondary Actions
                  _buildSettingTile(
                    icon: Icons.lock_outline_rounded,
                    title: t.translate('change_password'),
                    subtitle: "Last changed 3 months ago",
                    color: blue,
                    isStandalone: true,
                  ),

                  const SizedBox(height: 40),

                  /// 4. Logout
                  Column(
                    children: [
                      Container(
                        width: double.infinity,
                        margin: const EdgeInsets.symmetric(horizontal: 4),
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
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Color color, AppLocalizations t) => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
    decoration: BoxDecoration(
      color: color,
      borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32)
      ),
    ),
    child: Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            CircleAvatar(
              radius: 50, // Reduced from 50
              backgroundColor: Colors.white.withOpacity(0.1),
              child: const Icon(Icons.house_rounded, size: 48, color: Colors.white),
            ),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(color: Color(0xFF4BAF48), shape: BoxShape.circle),
              child: const Icon(Icons.verified_rounded, color: Colors.white, size: 12),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text("City Center Station", style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
        Text("${t.translate('station_id')} : STN-9920-X", style: TextStyle(color: Colors.white60, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    ),
  );

  Widget _buildSettingTile({required IconData icon, required String title, required String subtitle, Widget? trailing, required Color color, bool isStandalone = false}) => Container(
    decoration: isStandalone ? BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 20, offset: const Offset(0, 10))]
    ) : null,
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
        child: Icon(icon, color: color, size: 22),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
      subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.black26),
    ),
  );

  Widget _buildLanguageSelector(Color color, AppLocalizations t, bool isEnglish,) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(color: color.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(Icons.language_rounded, color: color, size: 22),
        ),
        const SizedBox(width: 16),
        Text(t.translate('app_language'), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(color: const Color(0xFFF0F4F8), borderRadius: BorderRadius.circular(12)),
          child: Row(
            children: [
              _buildLangBtn("EN", isEnglish, () {
                context.read<LanguageBloc>().add(
                  ChangeLanguageEvent(const Locale('en')),
                );
              }, color),

              _buildLangBtn("BN", !isEnglish, () {
                context.read<LanguageBloc>().add(
                  ChangeLanguageEvent(const Locale('bn')),
                );
              }, color),
            ],
          ),
        )
      ],
    ),
  );

  Widget _buildLangBtn(String label, bool isSelected, VoidCallback onTap, Color activeColor) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? activeColor : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        boxShadow: isSelected ? [BoxShadow(color: activeColor.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] : null,
      ),
      child: Text(
        label,
        style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    ),
  );

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const LogoutConfirmationDialog(),
    );
  }
}