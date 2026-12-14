import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';

import '../core/i18n/country_controller.dart';
import '../core/theme/app_theme.dart';
import '../l10n/generated/app_localizations.dart';

final List<Country> _countries = CountryService()
    .getAll()
    .where((country) => !country.iswWorldWide)
    .toList();

/// The country's name in the app's language, when `country_picker` has it.
String _nameOf(BuildContext context, Country country) =>
    CountryLocalizations.of(
      context,
    )?.countryName(countryCode: country.countryCode) ??
    country.name;

class CountryDropdown extends StatelessWidget {
  const CountryDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: CountryController.notifier,
      builder: (context, selected, _) {
        final suggestion = CountryController.deviceSuggestion;
        final l10n = AppLocalizations.of(context)!;
        final named = [
          for (final country in _countries) (country, _nameOf(context, country)),
        ]..sort((a, b) => a.$2.compareTo(b.$2));
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.country,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
                fontFamily: 'Nunito',
              ),
            ),
            const SizedBox(height: 6),
            DropdownMenu<String>(
              initialSelection: selected,
              hintText: l10n.chooseOrSearchCountry,
              enableFilter: true,
              enableSearch: true,
              requestFocusOnTap: true,
              expandedInsets: EdgeInsets.zero,
              menuHeight: 380,
              dropdownMenuEntries: [
                for (final (country, name) in named)
                  DropdownMenuEntry(value: country.countryCode, label: name),
              ],
              onSelected: (countryCode) async {
                if (countryCode != null) {
                  await CountryController.set(countryCode);
                }
              },
            ),
            if (selected == null) ...[
              const SizedBox(height: 6),
              Text(
                _suggestionText(context, suggestion, l10n),
                style: const TextStyle(
                  fontSize: 10.5,
                  color: AppColors.textMuted,
                  fontFamily: 'Nunito',
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  String _suggestionText(
    BuildContext context,
    String? suggestion,
    AppLocalizations l10n,
  ) {
    if (suggestion == null) {
      return l10n.chooseCountryForGuides;
    }

    final country = CountryService().findByCode(suggestion)!;
    return l10n.deviceSuggestion(_nameOf(context, country));
  }
}
