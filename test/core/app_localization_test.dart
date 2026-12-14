import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kiko_app/l10n/generated/app_localizations.dart';
import 'package:kiko_app/modules/onboarding/screens/onboarding_screen.dart';

Set<String> _messageKeys(String filename) {
  final messages =
      jsonDecode(File('lib/l10n/arb/$filename').readAsStringSync())
          as Map<String, dynamic>;
  return messages.keys
      .where((key) => key != '@@locale' && !key.startsWith('@'))
      .toSet();
}

void main() {
  test('all locale catalogs match the English translation template', () {
    final templateKeys = _messageKeys('app_en.arb');

    final localeFiles = Directory('lib/l10n/arb')
        .listSync()
        .map((file) => file.uri.pathSegments.last)
        .where((name) => name.endsWith('.arb') && name != 'app_en.arb');

    for (final localeFile in localeFiles) {
      expect(_messageKeys(localeFile), templateKeys, reason: localeFile);
    }
  });

  testWidgets('onboarding and health disclaimer render in Dari RTL', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('fa', 'AF'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: OnboardingScreen(onFinished: () {}),
      ),
    );

    expect(find.text('حمایت در\nخانه'), findsOneWidget);
    expect(
      find.text(
        'برای والدینی که می‌خواهند هر روز فرزندشان را راهنمایی کنند، حتی وقتی مرکز درمانی دور است یا هزینهٔ زیادی دارد.',
      ),
      findsOneWidget,
    );
    expect(
      Directionality.of(tester.element(find.text('حمایت در\nخانه'))),
      TextDirection.rtl,
    );

    await tester.tap(find.text('رد کردن'));
    await tester.pumpAndSettle();

    expect(find.text('این جایگزین تشخیص نیست.'), findsOneWidget);
    expect(find.text('متوجه شدم'), findsOneWidget);
  });

  test('Dari ARB includes the onboarding and disclaimer messages', () async {
    final l10n = await AppLocalizations.delegate.load(const Locale('fa', 'AF'));

    expect(l10n.onboardingReportsProtection, 'محافظت‌شده با PIN یا اثر انگشت');
    expect(l10n.visitGroup, 'دیدن گروه');
    expect(l10n.disclaimerScope, contains('نیازهای ویژه'));
    expect(l10n.homeTourStarsTitle, 'ستاره‌های کیکو');
    expect(l10n.homeTabSchedule, 'برنامه');
    expect(l10n.welcomeBackNamed('سارا'), 'برای سارا دوباره اینجا هستیم.');
  });
}
