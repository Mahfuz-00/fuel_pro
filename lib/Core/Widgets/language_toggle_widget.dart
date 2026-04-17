import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../Core/Utils/app_localizations.dart';
import '../../Features/Common/Language/Bloc/language_bloc.dart';

class LanguageToggleWidget extends StatelessWidget {
  const LanguageToggleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final isEnglish = Localizations.localeOf(context).languageCode == 'en';

    const blue = Color(0xFF0A4673);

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
            context,
            label: t.translate('english'),
            isSelected: isEnglish,
            onTap: () => _changeLanguage(context, true),
          ),
          _toggleItem(
            context,
            label: t.translate('bangla'),
            isSelected: !isEnglish,
            onTap: () => _changeLanguage(context, false),
          ),
        ],
      ),
    );
  }

  void _changeLanguage(BuildContext context, bool english) {
    context.read<LanguageBloc>().add(
      ChangeLanguageEvent(
        english ? const Locale('en') : const Locale('bn'),
      ),
    );
  }

  Widget _toggleItem(
      BuildContext context, {
        required String label,
        required bool isSelected,
        required VoidCallback onTap,
      }) {
    const blue = Color(0xFF0A4673);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? blue : Colors.transparent,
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
}