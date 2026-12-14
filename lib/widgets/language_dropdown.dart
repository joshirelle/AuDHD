import 'package:flutter/material.dart';

import '../core/i18n/language_controller.dart';
import '../core/theme/app_theme.dart';
import '../l10n/generated/app_localizations.dart';

/// Lets a parent read the app in a language other than their country's
/// default, e.g. Tamil-speaking parents in India or French speakers in Canada.
/// Each language is listed in its own script so it can be found without
/// reading the current one.
class LanguageDropdown extends StatelessWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: LanguageController.notifier,
      builder: (context, selected, _) {
        final l10n = AppLocalizations.of(context)!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.appLanguage,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
                fontFamily: 'Nunito',
              ),
            ),
            const SizedBox(height: 6),
            DropdownMenu<AppLanguage>(
              key: ValueKey(selected),
              initialSelection: selected,
              expandedInsets: EdgeInsets.zero,
              menuHeight: 380,
              dropdownMenuEntries: [
                for (final language in AppLanguage.values)
                  DropdownMenuEntry(
                    value: language,
                    label: language.nativeName,
                  ),
              ],
              onSelected: (language) async {
                if (language != null && language != selected) {
                  await LanguageController.choose(language);
                }
              },
            ),
          ],
        );
      },
    );
  }
}
