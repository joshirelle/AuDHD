import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kiko_app/core/i18n/country_controller.dart';
import 'package:kiko_app/core/i18n/language_controller.dart';
import 'package:kiko_app/core/utils/date_formatter.dart';
import 'package:kiko_app/modules/consultation/widgets/prep_guide_widget.dart';
import 'package:kiko_app/modules/settings/screens/app_settings_screen.dart';
import 'package:kiko_app/l10n/generated/app_localizations.dart';
import 'package:kiko_app/widgets/app_preferences_card.dart';
import 'package:kiko_app/widgets/country_dropdown.dart';

Widget _localizedApp(Widget child, {Locale? locale}) {
  return MaterialApp(
    locale: locale ?? LanguageController.current.locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );
}

void main() {
  late Directory tempDir;

  setUpAll(() async {
    tempDir = await Directory.systemTemp.createTemp('audhd_country');
    Hive.init(tempDir.path);
    await Hive.openBox<String>('app_prefs');
  });

  tearDownAll(() async {
    await Hive.close();
    await tempDir.delete(recursive: true);
  });

  setUp(() async {
    await Hive.box<String>('app_prefs').clear();
    CountryController.refreshFromStorage();
    LanguageController.refreshFromStorage();
  });

  test('country remains unset until the user confirms a choice', () {
    expect(CountryController.current, isNull);
    expect(CountryController.isPhilippines, isFalse);
  });

  test('a fresh install defaults to English', () async {
    await Hive.box<String>('app_prefs').delete('selected_language');
    await Hive.box<String>('app_prefs').delete('selected_country');
    LanguageController.refreshFromStorage();

    expect(LanguageController.current, AppLanguage.english);
  });

  test('country automatically selects the app language', () async {
    await Hive.box<String>('app_prefs').put('selected_country', 'PH');
    await Hive.box<String>('app_prefs').delete('selected_language');
    LanguageController.refreshFromStorage();

    expect(LanguageController.current, AppLanguage.filipino);
  });

  test('a country selects the mother tongue most people speak there', () async {
    await CountryController.set('AF');
    expect(LanguageController.current, AppLanguage.dari);

    await CountryController.set('MX');
    expect(LanguageController.current, AppLanguage.spanish);

    await CountryController.set('JP');
    expect(LanguageController.current, AppLanguage.japanese);

    await CountryController.set('EG');
    expect(LanguageController.current, AppLanguage.arabic);
  });

  test('a country whose mother tongue the app lacks uses English', () async {
    // Most people in Senegal speak Wolof first; French is a second language.
    await CountryController.set('SN');
    expect(LanguageController.current, AppLanguage.english);

    await CountryController.set('DE');
    expect(LanguageController.current, AppLanguage.english);
  });

  test('a chosen language survives a restart until the country changes', () async {
    await CountryController.set('IN');
    expect(LanguageController.current, AppLanguage.hindi);

    await LanguageController.choose(AppLanguage.english);
    await LanguageController.refreshFromStorage();
    expect(LanguageController.current, AppLanguage.english);

    await CountryController.set('BR');
    expect(LanguageController.current, AppLanguage.portuguese);
    await LanguageController.refreshFromStorage();
    expect(LanguageController.current, AppLanguage.portuguese);
  });

  test('untranslated content falls back to English in the Dari locale', () {
    LanguageController.notifier.value = AppLanguage.dari;

    expect(tr('Filipino text', 'English text'), 'English text');
    expect(DateFormatter.longDate(DateTime(2026, 1, 2)), 'January 2, 2026');
  });

  test(
    'country choice persists and can be restored from preferences',
    () async {
      await CountryController.set('PH');

      expect(Hive.box<String>('app_prefs').get('selected_country'), 'PH');
      expect(CountryController.isPhilippines, isTrue);
      expect(LanguageController.current, AppLanguage.filipino);

      CountryController.refreshFromStorage();
      expect(CountryController.current, 'PH');

      await CountryController.set('US');
      expect(CountryController.current, 'US');
      expect(CountryController.isPhilippines, isFalse);
      expect(LanguageController.current, AppLanguage.english);
    },
  );

  test('legacy language preference cannot override selected country', () async {
    await Hive.box<String>('app_prefs').put('selected_country', 'US');
    await Hive.box<String>('app_prefs').put('selected_language', 'fil');
    LanguageController.refreshFromStorage();

    expect(LanguageController.current, AppLanguage.english);

    await CountryController.set('PH');
    expect(LanguageController.current, AppLanguage.filipino);

    await CountryController.set('US');
    expect(LanguageController.current, AppLanguage.english);

    LanguageController.setFromCountry('PH');
    await CountryController.set('US');
    expect(LanguageController.current, AppLanguage.english);
  });

  test('legacy Other country preference remains unselected', () async {
    await Hive.box<String>('app_prefs').put('selected_country', 'OTHER');
    CountryController.refreshFromStorage();

    expect(CountryController.current, isNull);
    expect(CountryController.isPhilippines, isFalse);
  });

  testWidgets('app preferences show searchable country dropdown', (
    tester,
  ) async {
    await tester.pumpWidget(_localizedApp(const AppPreferencesCard()));

    expect(find.text('Language and country'), findsOneWidget);
    expect(find.text('Wika ng app'), findsNothing);
    expect(find.byType(CountryDropdown), findsOneWidget);
    expect(find.byType(DropdownMenu<AppLanguage>), findsOneWidget);

    final countryDropdown = tester.widget<DropdownMenu<String>>(
      find.byType(DropdownMenu<String>),
    );
    expect(countryDropdown.dropdownMenuEntries.length, greaterThan(200));
    expect(
      countryDropdown.dropdownMenuEntries.every(
        (entry) => entry.leadingIcon == null && entry.labelWidget == null,
      ),
      isTrue,
    );

    await tester.tap(find.byType(DropdownMenu<String>));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.descendant(
        of: find.byType(DropdownMenu<String>),
        matching: find.byType(TextField),
      ),
      'phil',
    );
    await tester.pumpAndSettle();
    expect(find.text('Philippines'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpAndSettle();
  });

  testWidgets('selected country displays its name without a flag', (
    tester,
  ) async {
    await tester.runAsync(() => CountryController.set('PH'));
    await tester.pumpWidget(_localizedApp(const AppPreferencesCard()));
    await tester.pumpAndSettle();

    expect(find.text('Philippines'), findsOneWidget);
    final countryDropdown = tester.widget<DropdownMenu<String>>(
      find.byType(DropdownMenu<String>),
    );
    expect(countryDropdown.leadingIcon, isNull);
  });

  testWidgets('Settings uses the first Dari translation batch', (tester) async {
    await tester.pumpWidget(
      _localizedApp(
        const AppSettingsScreen(),
        locale: const Locale('fa', 'AF'),
      ),
    );

    expect(find.text('تنظیمات'), findsOneWidget);
    expect(find.text('زبان و کشور'), findsOneWidget);
    expect(find.text('کشور'), findsOneWidget);
    expect(
      find.text(
        'زبان برنامه بر اساس زبان مادری بیشتر مردم کشور انتخاب‌شده تعیین می‌شود. می‌توانید در پایین زبان دیگری انتخاب کنید.',
      ),
      findsOneWidget,
    );
    expect(
      Directionality.of(tester.element(find.text('کشور'))),
      TextDirection.rtl,
    );
    final l10n = AppLocalizations.of(tester.element(find.text('کشور')))!;
    expect(l10n.chooseOrSearchCountry, 'یک کشور را انتخاب یا جست‌وجو کنید');
    expect(
      l10n.chooseCountryForGuides,
      'برای نمایش راهنماهای مرتبط، یک کشور انتخاب کنید.',
    );
    expect(
      l10n.deviceSuggestion('افغانستان'),
      'پیشنهاد دستگاه: افغانستان. برای تأیید انتخاب کنید.',
    );
  });

  testWidgets('consultation guide only shows DSWD link for Philippines', (
    tester,
  ) async {
    await tester.runAsync(() => CountryController.set('US'));
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: PrepGuideWidget())),
    );
    await tester.drag(find.byType(ListView), const Offset(0, -2000));
    await tester.pumpAndSettle();

    expect(find.text('Tulong sa gastos (DSWD)'), findsNothing);

    await tester.runAsync(() => CountryController.set('PH'));
    await tester.pump();

    expect(find.text('Tulong sa gastos (DSWD)'), findsOneWidget);
  });
}
