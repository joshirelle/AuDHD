import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kiko_app/core/i18n/country_controller.dart';
import 'package:kiko_app/core/i18n/language_controller.dart';
import 'package:kiko_app/modules/home/widgets/whats_new_sheet.dart';

const String _dswdTitle = 'Help with the cost from the DSWD';

Future<void> _pumpSheet(WidgetTester tester) async {
  // Tall enough that the list builds every item at once.
  tester.view.physicalSize = const Size(1080, 6000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: Builder(builder: (context) => WhatsNewSheet(host: context)),
      ),
    ),
  );
}

void main() {
  setUp(() => LanguageController.notifier.value = AppLanguage.english);
  tearDown(() => CountryController.notifier.value = null);

  testWidgets('shows the DSWD item when the country is the Philippines', (
    tester,
  ) async {
    CountryController.notifier.value = 'PH';
    await _pumpSheet(tester);

    expect(find.text(_dswdTitle), findsOneWidget);
  });

  testWidgets('hides the DSWD item for any other country', (tester) async {
    CountryController.notifier.value = 'US';
    await _pumpSheet(tester);

    expect(find.text(_dswdTitle), findsNothing);
  });

  testWidgets('hides the DSWD item while no country is chosen', (tester) async {
    CountryController.notifier.value = null;
    await _pumpSheet(tester);

    expect(find.text(_dswdTitle), findsNothing);
  });

  testWidgets('leads with the new language and report items', (tester) async {
    await _pumpSheet(tester);

    expect(find.text('In your own language'), findsOneWidget);
    expect(find.text('Reports in your language'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('In your own language')).dy,
      lessThan(tester.getTopLeft(find.text('Five sections at the bottom')).dy),
    );
  });
}
