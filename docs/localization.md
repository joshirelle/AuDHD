# App localization

AuDHD shows every parent the app in their mother tongue. The country they
choose sets the language; they can pick another one in Settings.

## Languages

| Language | Code | Locale | Source of text |
| --- | --- | --- | --- |
| English | `en` | `en` | Written in the code |
| Filipino | `fil` | `fil` | Written in the code |
| Spanish | `es` | `es` | `assets/i18n/es.json` |
| Arabic | `ar` | `ar` (RTL) | `assets/i18n/ar.json` |
| Chinese (Simplified) | `zh` | `zh` | `assets/i18n/zh.json` |
| Hindi | `hi` | `hi` | `assets/i18n/hi.json` |
| Portuguese | `pt` | `pt` | `assets/i18n/pt.json` |
| French | `fr` | `fr` | `assets/i18n/fr.json` |
| Indonesian | `id` | `id` | `assets/i18n/id.json` |
| Russian | `ru` | `ru` | `assets/i18n/ru.json` |
| Japanese | `ja` | `ja` | `assets/i18n/ja.json` |
| Dari | `prs` | `fa_AF` (RTL) | `assets/i18n/prs.json` |

The languages are listed in `AppLanguage` (`lib/core/i18n/language_controller.dart`).

## Which language a country gets

`CountryLanguages` (`lib/core/i18n/country_languages.dart`) maps a country to
the app language that is the **first language of the largest group of people
there**. A country whose main mother tongue the app does not have yet gets
English, even when one of the app's languages is official there as a second
language (French in Senegal, Portuguese in Mozambique). Parents can still pick
any language in Settings.

Choosing a country resets the language to that country's default. A language
picked in Settings is stored as `app_language` in the prefs box. The old
`selected_language` key is ignored on purpose.

## How text is translated

There are two mechanisms.

1. **`tr(filipino, english)`**, used for nearly all app text and content.
   Filipino and English sit together at the call site. Every other language
   looks the English text up in its catalog, `assets/i18n/<code>.json`, which
   maps the English text to the translation. English is shown when a
   translation is missing.
   - Use `trArgs(fil, eng, {'name': value})` with `{name}` placeholders when
     a value is inserted. Never interpolate (`'$count items'`) inside `tr()`:
     the English text is the catalog key, so it must not change at runtime.
   - Use `trList(fil, eng)` for lists, such as the steps of an activity.
2. **ARB files** (`lib/l10n/arb/app_<locale>.arb`) for the newer screens
   (Settings, onboarding, the health disclaimer, Home navigation). Every
   locale needs an ARB file, even when it is short: it also tells Flutter that
   the locale is supported, which gives Material widgets the right language
   and right-to-left layout.

### After changing any user-visible text

1. Regenerate the list of texts to translate:

   ```sh
   UPDATE_I18N=1 flutter test test/i18n/translation_catalog_test.dart
   ```

   This writes `tool/i18n/source.json`. It reads `tr()` literals from the
   code, the translatable fields of `assets/data/sensory_activities.json`, and
   text kept inside enums and content lists (read by running them).
2. Translate the new keys in every `assets/i18n/<code>.json`.
3. Run `flutter test test/i18n`. It fails if a catalog is missing a text, has
   a text the app no longer uses, or changed a `{placeholder}`.

`dart run tool/i18n/extract.dart` lists any `tr()` call that interpolates a
value.

## What is never machine-translated

- **M-CHAT-R/F and NICHQ Vanderbilt questions** are validated instruments
  with licensed official translations. In Filipino they show Tagalog with the
  English below. In every other language they show the English questions with
  a note that there is no official translation yet
  (`OfficialQuestionText`). Add a language here only from an official
  translation.
- Philippine-only content (DSWD offices, verified centers) is shown only to
  the Philippines.

## Dates

Filipino and English use the app's own month and weekday names. Every other
language uses `package:intl` (`DateFormatter`); `main()` calls
`initializeDateFormatting()` for this.

## PDF reports

PDFs use Nunito (Latin and Cyrillic) with Noto Sans Arabic and Noto Sans
Devanagari as fallbacks (`assets/fonts/pdf/`, SIL Open Font License), and run
right to left in Arabic and Dari (`PdfFonts`). Chinese and Japanese PDFs need a
CJK font, which has not been added yet. The PDF library does not shape
Devanagari conjuncts, so some Hindi words can look wrong in the PDF; the app
screens are not affected.

## Review

The catalogs were written by machine translation. Have a native speaker
review each one, starting with the health and screening wording. Reviewers
only need the language's JSON file: each line is the English text and its
translation.
