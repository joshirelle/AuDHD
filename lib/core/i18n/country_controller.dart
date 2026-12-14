import 'package:flutter/foundation.dart';
import 'package:country_picker/country_picker.dart';

import 'language_controller.dart';
import '../../data/services/hive_service.dart';

/// Choosing a country sets the app language to that country's mother tongue
/// (see `CountryLanguages`); only the Philippines enables country-specific
/// DSWD features.
class CountryController {
  static const String _key = 'selected_country';
  static final CountryService _countryService = CountryService();

  static final ValueNotifier<String?> notifier = ValueNotifier(_read());

  static String? get current => notifier.value;
  static bool get isPhilippines => current == 'PH';

  /// The device region is a suggestion only; it is never saved automatically.
  static String? get deviceSuggestion {
    final countryCode = PlatformDispatcher.instance.locale.countryCode
        ?.toUpperCase();
    if (countryCode == null || _findCountry(countryCode) == null) return null;
    return countryCode;
  }

  static String? _read() {
    Object? saved;
    try {
      saved = HiveService.getPrefsBox().get(_key);
    } catch (_) {
      return null;
    }

    if (saved is! String) return null;
    return _findCountry(saved.toUpperCase())?.countryCode;
  }

  static Country? _findCountry(String countryCode) {
    final country = _countryService.findByCode(countryCode);
    return country?.iswWorldWide == false ? country : null;
  }

  static Future<void> set(String countryCode) async {
    final country = _findCountry(countryCode.toUpperCase());
    if (country == null) {
      throw ArgumentError.value(countryCode, 'countryCode', 'Unknown country');
    }

    await HiveService.getPrefsBox().put(_key, country.countryCode);
    await LanguageController.setFromCountry(country.countryCode);
    notifier.value = country.countryCode;
  }

  static void refreshFromStorage() => notifier.value = _read();
}
