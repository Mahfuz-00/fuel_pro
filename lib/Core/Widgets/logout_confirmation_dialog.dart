import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../Core/Utils/app_localizations.dart';

class LogoutConfirmationDialog extends StatelessWidget {
  final VoidCallback? onConfirm;

  const LogoutConfirmationDialog({super.key, this.onConfirm});

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF0A4673);
    const red = Colors.redAccent;

    final t = AppLocalizations.of(context);

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      contentPadding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: red.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.logout_rounded, color: red, size: 32),
          ),
          const SizedBox(height: 24),

          // Title
          Text(
            t.translate('logout'),
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              letterSpacing: 1,
              color: blue,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 12),

          // Description
          Text(
            t.translate('logout_desc'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
              height: 1.5,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 32),

          // Buttons
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    t.translate('cancel').toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);

                    if (onConfirm != null) {
                      onConfirm!();
                    } else {
                      context.go('/login');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: red,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    t.translate('logout_button').toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}