import 'language_controller.dart';

/// Default app language per country: the mother tongue of most people there,
/// when the app has it. Countries whose main mother tongue the app does not
/// have yet fall back to English. Parents can always pick another language
/// in Settings.
///
/// Rule: a country is listed only when one of the app's languages is the
/// first language of the largest group of its people. An official language
/// that is mostly a second language there (French in Senegal, Portuguese in
/// Mozambique) does not count. When a language is added to the app, add the
/// countries where it is the main mother tongue.
class CountryLanguages {
  const CountryLanguages._();

  static AppLanguage defaultFor(String? countryCode) =>
      _byCountry[countryCode?.toUpperCase()] ?? AppLanguage.english;

  static const Map<String, AppLanguage> _byCountry = {
    // Filipino
    'PH': AppLanguage.filipino,

    // Spanish
    'AD': AppLanguage.spanish,
    'AR': AppLanguage.spanish,
    'BO': AppLanguage.spanish,
    'CL': AppLanguage.spanish,
    'CO': AppLanguage.spanish,
    'CR': AppLanguage.spanish,
    'CU': AppLanguage.spanish,
    'DO': AppLanguage.spanish,
    'EC': AppLanguage.spanish,
    'ES': AppLanguage.spanish,
    'GT': AppLanguage.spanish,
    'HN': AppLanguage.spanish,
    'MX': AppLanguage.spanish,
    'NI': AppLanguage.spanish,
    'PA': AppLanguage.spanish,
    'PE': AppLanguage.spanish,
    'PR': AppLanguage.spanish,
    'PY': AppLanguage.spanish,
    'SV': AppLanguage.spanish,
    'UY': AppLanguage.spanish,
    'VE': AppLanguage.spanish,

    // Arabic
    'AE': AppLanguage.arabic,
    'BH': AppLanguage.arabic,
    'DZ': AppLanguage.arabic,
    'EG': AppLanguage.arabic,
    'EH': AppLanguage.arabic,
    'IQ': AppLanguage.arabic,
    'JO': AppLanguage.arabic,
    'KW': AppLanguage.arabic,
    'LB': AppLanguage.arabic,
    'LY': AppLanguage.arabic,
    'MA': AppLanguage.arabic,
    'MR': AppLanguage.arabic,
    'OM': AppLanguage.arabic,
    'PS': AppLanguage.arabic,
    'QA': AppLanguage.arabic,
    'SA': AppLanguage.arabic,
    'SD': AppLanguage.arabic,
    'SY': AppLanguage.arabic,
    'TN': AppLanguage.arabic,
    'YE': AppLanguage.arabic,

    // Chinese (Simplified is the only script so far)
    'CN': AppLanguage.chinese,
    'HK': AppLanguage.chinese,
    'MO': AppLanguage.chinese,
    'TW': AppLanguage.chinese,

    // Hindi
    'IN': AppLanguage.hindi,

    // Portuguese
    'AO': AppLanguage.portuguese,
    'BR': AppLanguage.portuguese,
    'PT': AppLanguage.portuguese,
    'ST': AppLanguage.portuguese,

    // French
    'BL': AppLanguage.french,
    'FR': AppLanguage.french,
    'GF': AppLanguage.french,
    'GP': AppLanguage.french,
    'MC': AppLanguage.french,
    'MF': AppLanguage.french,
    'MQ': AppLanguage.french,
    'NC': AppLanguage.french,
    'PF': AppLanguage.french,
    'PM': AppLanguage.french,
    'RE': AppLanguage.french,

    // Indonesian
    'ID': AppLanguage.indonesian,

    // Russian
    'BY': AppLanguage.russian,
    'RU': AppLanguage.russian,

    // Japanese
    'JP': AppLanguage.japanese,

    // Dari; Iranian Persian shares its script and is mutually intelligible.
    'AF': AppLanguage.dari,
    'IR': AppLanguage.dari,
  };
}
