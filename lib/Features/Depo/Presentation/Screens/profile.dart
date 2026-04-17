import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../Core/Utils/app_localizations.dart';
import '../../../../Core/Widgets/language_toggle_widget.dart';
import '../../../../Core/Widgets/logout_confirmation_dialog.dart';
import '../../../Common/Language/Bloc/language_bloc.dart';

class DepoProfileScreen extends StatefulWidget {
  const DepoProfileScreen({super.key});

  @override
  State<DepoProfileScreen> createState() => _DepoProfileScreenState();
}

class _DepoProfileScreenState extends State<DepoProfileScreen> {

  @override
  Widget build(BuildContext context) {
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';
    const blue = Color(0xFF0A4673);
    const surfaceColor = Color(0xFFFBFDFB);
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: surfaceColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 100),
        child: Column(
          children: [
            /// 1. Profile Header Zone
            const SizedBox(height: 20),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: blue.withOpacity(0.1), width: 4),
                  ),
                  child: const CircleAvatar(
                    radius: 55,
                    backgroundColor: blue,
                    child: Icon(Icons.business_center_rounded, size: 45, color: Colors.white),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(color: Color(0xFF4BAF48), shape: BoxShape.circle),
                  child: const Icon(Icons.verified_user_rounded, color: Colors.white, size: 16),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Alex Smith",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: blue),
            ),
            Text(
              t.translate('main_depo_handler'),
              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 14),
            ),

            const SizedBox(height: 48),

            /// 2. Information Fields
            _sectionLabel(t.translate('personal_info').toUpperCase()),
            _buildEditableField(t.translate('full_name'), "Alex Smith", Icons.person_outline_rounded),
            _buildEditableField(t.translate('contact_number'), "+880 1XXX XXXXXX", Icons.phone_android_rounded),

            const SizedBox(height: 32),

            /// 3. Settings - Updated to Toggle
            _sectionLabel(t.translate('app_language').toUpperCase()),
            const LanguageToggleWidget(),

            const SizedBox(height: 40),

            /// 4. Highlighted Logout Button
            Column(
              children: [
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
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

            const SizedBox(height: 20),
            Text(
              "${t.translate('version')} 2.0.4-stable",
              style: TextStyle(color: Colors.black26, fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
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

  Widget _buildEditableField(String label, String value, IconData icon) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.black.withOpacity(0.05)),
      boxShadow: [
        BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
      ],
    ),
    child: Row(
      children: [
        Icon(icon, color: const Color(0xFF0A4673).withOpacity(0.5), size: 22),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
              Text(value, style: const TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF0A4673), fontSize: 15)),
            ],
          ),
        ),
        const Icon(Icons.edit_rounded, size: 18, color: Colors.black12),
      ],
    ),
  );

  void _changeLanguage(bool english) {
    context.read<LanguageBloc>().add(
      ChangeLanguageEvent(
        english ? const Locale('en') : const Locale('bn'),
      ),
    );
  }

  Widget _buildLanguageToggle(Color blue) {
    final t = AppLocalizations.of(context);
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black.withOpacity(0.05)),
      ),
      child: Row(
        children: [
          _toggleItem(
            t.translate('english'),
            isEnglish,
                () => _changeLanguage(true),
          ),
          _toggleItem(
            t.translate('bangla'),
            !isEnglish,
                () => _changeLanguage(false),
          ),
        ],
      ),
    );
  }

  Widget _toggleItem(String label, bool isSelected, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF0A4673) : Colors.transparent,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black38,
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showLogoutConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const LogoutConfirmationDialog(),
    );
  }
}