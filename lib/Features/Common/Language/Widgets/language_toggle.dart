import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../Bloc/language_bloc.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageBloc, LanguageState>(
      builder: (context, state) {
        final isEnglish = state.locale.languageCode == 'en';

        return Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.grey.shade300,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildOption(context, "EN", isEnglish, true),
              _buildOption(context, "BN", !isEnglish, false),
            ],
          ),
        );
      },
    );
  }

  Widget _buildOption(
      BuildContext context,
      String text,
      bool selected,
      bool isEnglish,
      ) {
    return GestureDetector(
      onTap: () {
        context.read<LanguageBloc>().add(
          ChangeLanguageEvent(Locale(isEnglish ? 'en' : 'bn')),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? Colors.green : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: selected ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}