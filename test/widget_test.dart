import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kiko_app/core/i18n/language_controller.dart';
import 'package:kiko_app/modules/screening/screens/screening_home_screen.dart';

void main() {
  tearDown(() => LanguageController.notifier.value = AppLanguage.english);

  testWidgets('Ipinapakita ng screening hub ang tatlong opsyon', (WidgetTester tester) async {
    LanguageController.notifier.value = AppLanguage.english;
    await tester.pumpWidget(const MaterialApp(home: ScreeningHomeScreen()));

    expect(find.text('M-CHAT-R Autism Screening'), findsOneWidget);
    expect(find.text('Vanderbilt ADHD Screening'), findsOneWidget);
    expect(find.text('Past Test Records'), findsOneWidget);
  });
}
