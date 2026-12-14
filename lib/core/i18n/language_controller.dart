import 'package:flutter/widgets.dart';

import '../../data/services/hive_service.dart';
import 'country_languages.dart';
import 'translation_catalog.dart';

/// Every language the app can show. [code] is what is stored in Hive and the
/// name of the language's catalog in `assets/i18n/`; [nativeName] is how the
/// language is listed in Settings, written in that language.
enum AppLanguage {
  english('en', Locale('en'), 'English'),
  filipino('fil', Locale('fil'), 'Filipino'),
  spanish('es', Locale('es'), 'Español'),
  arabic('ar', Locale('ar'), 'العربية'),
  chinese('zh', Locale('zh'), '中文（简体）'),
  hindi('hi', Locale('hi'), 'हिन्दी'),
  portuguese('pt', Locale('pt'), 'Português'),
  french('fr', Locale('fr'), 'Français'),
  indonesian('id', Locale('id'), 'Bahasa Indonesia'),
  russian('ru', Locale('ru'), 'Русский'),
  japanese('ja', Locale('ja'), '日本語'),
  dari('prs', Locale('fa', 'AF'), 'دری');

  const AppLanguage(this.code, this.locale, this.nativeName);

  final String code;
  final Locale locale;
  final String nativeName;

  /// Filipino and English are written next to each other in the code; every
  /// other language comes from its catalog.
  bool get usesCatalog => this != english && this != filipino;

  /// Locale name for `package:intl` date formatting.
  String get intlLocale => locale.languageCode;

  static AppLanguage? fromCode(Object? code) {
    for (final language in values) {
      if (language.code == code) return language;
    }
    return null;
  }
}

/// Wika ng app. Itinatakda ito ng piniling bansa (ang mother tongue doon),
/// at maaaring palitan ng magulang sa Settings.
class LanguageController {
  static const String _countryKey = 'selected_country';

  /// Separate from the old `selected_language` key, which older versions
  /// stored and which must not override the country any more.
  static const String _overrideKey = 'app_language';

  static final ValueNotifier<AppLanguage> notifier = ValueNotifier(_read());

  static AppLanguage get current => notifier.value;
  static bool get isFilipino => current == AppLanguage.filipino;

  static AppLanguage _read() {
    try {
      final prefs = HiveService.getPrefsBox();
      final chosen = AppLanguage.fromCode(prefs.get(_overrideKey));
      if (chosen != null) return chosen;
      final country = prefs.get(_countryKey);
      return CountryLanguages.defaultFor(country is String ? country : null);
    } catch (_) {
      return AppLanguage.english;
    }
  }

  /// Loads the stored language's catalog. Call once before `runApp`.
  static Future<void> init() => _apply(_read());

  /// A newly chosen country resets the language to that country's default.
  static Future<void> setFromCountry(String? countryCode) async {
    await HiveService.getPrefsBox().delete(_overrideKey);
    await _apply(CountryLanguages.defaultFor(countryCode));
  }

  /// The parent picked a language other than the country's default.
  static Future<void> choose(AppLanguage language) async {
    await HiveService.getPrefsBox().put(_overrideKey, language.code);
    await _apply(language);
  }

  /// Kailangan matapos ang pagbalik ng datos: nasa Hive na ang bagong wika
  /// pero luma pa ang hawak sa memorya.
  static Future<void> refreshFromStorage() => _apply(_read());

  static Future<void> _apply(AppLanguage language) async {
    if (language.usesCatalog) {
      await TranslationCatalog.load(language.code);
    } else {
      TranslationCatalog.clear();
    }
    notifier.value = language;
  }
}

/// Pumipili ng teksto ayon sa wika.
///
/// Magkasama ang Filipino at English sa mismong pinaggagamitan. Ang ibang
/// wika ay hinahanap sa catalog gamit ang English bilang susi, kaya hindi
/// dapat may `$variable` sa loob ng teksto — gamitin ang [trArgs] para doon.
/// English ang lumalabas habang wala pang salin.
String tr(String fil, String eng) => switch (LanguageController.current) {
  AppLanguage.filipino => fil,
  AppLanguage.english => eng,
  _ => TranslationCatalog.lookup(eng),
};

/// [tr] para sa tekstong may halagang ipinapasok, gamit ang `{pangalan}`:
/// `trArgs('{n} ulit', '{n} times', {'n': count})`.
String trArgs(String fil, String eng, Map<String, Object?> args) {
  var text = tr(fil, eng);
  args.forEach((name, value) => text = text.replaceAll('{$name}', '$value'));
  return text;
}

/// [tr] para sa listahan, gaya ng mga hakbang ng isang gawain.
List<String> trList(List<String> fil, List<String> eng) =>
    switch (LanguageController.current) {
      AppLanguage.filipino => fil,
      AppLanguage.english => eng,
      _ => [for (final item in eng) TranslationCatalog.lookup(item)],
    };
