import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import '../l10n/generated/app_localizations.dart';
import 'country_dropdown.dart';
import 'language_dropdown.dart';
import 'kiko_card.dart';

class AppPreferencesCard extends StatelessWidget {
  const AppPreferencesCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return KikoCard(
      backgroundColor: AppColors.surface,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.tune_rounded,
                size: 19,
                color: AppColors.accentBlue,
              ),
              const SizedBox(width: 8),
              Text(
                l10n.languageAndCountry,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textDark,
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const CountryDropdown(),
          const SizedBox(height: 14),
          const LanguageDropdown(),
          const SizedBox(height: 8),
          Text(
            l10n.countrySetsLanguage,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textMuted,
              fontFamily: 'Nunito',
            ),
          ),
        ],
      ),
    );
  }
}
