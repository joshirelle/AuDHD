// Keeps tool/i18n/source.json and the language catalogs in assets/i18n/ in
// step with the app.
//
// After changing any user-visible text, regenerate the source list with
//
//   UPDATE_I18N=1 flutter test test/i18n/translation_catalog_test.dart
//
// and translate the new keys in every catalog.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:kiko_app/core/constants/behavior_constants.dart';
import 'package:kiko_app/core/constants/milestone_constants.dart';
import 'package:kiko_app/core/constants/sensory_labels.dart';
import 'package:kiko_app/core/enums/skill_area.dart';
import 'package:kiko_app/core/i18n/language_controller.dart';
import 'package:kiko_app/core/i18n/translation_catalog.dart';
import 'package:kiko_app/core/models/mood_type.dart';
import 'package:kiko_app/core/models/schedule_task.dart';
import 'package:kiko_app/data/models/child_profile.dart';
import 'package:kiko_app/modules/home/data/parent_tips.dart';
import 'package:kiko_app/modules/home/widgets/add_reward_dialog.dart';
import 'package:kiko_app/modules/milestones/models/milestone.dart';
import 'package:kiko_app/modules/schedule/data/task_suggestions.dart';
import 'package:kiko_app/modules/screening/widgets/screening_category.dart';

import '../../tool/i18n/extractor.dart';

const String _sourcePath = 'tool/i18n/source.json';

/// Text that reaches `tr()` through a variable (enums, content lists) and so
/// cannot be read from the code. Reading each label with a catalog language
/// active sends its English key through [TranslationCatalog.lookup].
Set<String> _collectRuntimeStrings() {
  final seen = <String>{};
  TranslationCatalog.onLookup = seen.add;
  final previous = LanguageController.notifier.value;
  LanguageController.notifier.value = AppLanguage.spanish;
  try {
    for (final options in [
      BehaviorConstants.antecedentOptions,
      BehaviorConstants.behaviorOptions,
      BehaviorConstants.consequenceOptions,
      BehaviorConstants.sensoryOptions,
    ]) {
      for (final option in options) {
        option.label;
      }
    }
    for (var months = 0; months <= 120; months++) {
      MilestoneConstants.screeningNotice(months);
    }
    for (final milestone in MilestoneConstants.milestones) {
      milestone.title;
      milestone.ageLabel;
    }
    for (final domain in MilestoneDomain.values) {
      domain.label;
    }
    SensoryLabels.allLabels;
    for (final area in SkillArea.values) {
      area.label;
      area.description;
    }
    for (final mood in MoodType.values) {
      mood.label;
    }
    for (final time in ScheduleTimeOfDay.values) {
      time.displayLabel;
    }
    for (final task in ScheduleTask.defaults) {
      task.title;
    }
    for (final gender in Gender.values) {
      gender.label;
    }
    for (final focus in SupportFocus.values) {
      focus.label;
    }
    for (final tip in ParentTips.all) {
      tip.text;
    }
    AddRewardDialog.suggestionLabels;
    for (final suggestion in TaskSuggestions.all) {
      suggestion.title;
      suggestion.why;
    }
    for (final category in ScreeningCategory.all) {
      category.label;
    }
  } finally {
    LanguageController.notifier.value = previous;
    TranslationCatalog.onLookup = null;
  }
  return seen;
}

Map<String, String> _buildSource() {
  final result = extract(Directory.current.path);
  for (final english in _collectRuntimeStrings()) {
    result.add(english, '');
  }
  final keys = result.strings.keys.toList()..sort();
  return {for (final key in keys) key: result.strings[key]!};
}

Map<String, String> _readJson(String path) =>
    (jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>).map(
      (key, value) => MapEntry(key, value as String),
    );

final RegExp _placeholder = RegExp(r'\{[a-zA-Z]+\}');

Set<String> _placeholders(String text) =>
    _placeholder.allMatches(text).map((m) => m.group(0)!).toSet();

void main() {
  test('no tr() call interpolates a value into its text', () {
    final result = extract(Directory.current.path);
    expect(
      result.interpolated.map((call) => call.toString()),
      isEmpty,
      reason:
          'Use trArgs() with {name} placeholders so the English text '
          'stays a fixed catalog key.',
    );
  });

  test('tool/i18n/source.json lists every translatable text', () {
    final source = _buildSource();
    final encoded = '${const JsonEncoder.withIndent('  ').convert(source)}\n';
    if (Platform.environment['UPDATE_I18N'] == '1') {
      File(_sourcePath)
        ..createSync(recursive: true)
        ..writeAsStringSync(encoded);
    }
    expect(
      File(_sourcePath).readAsStringSync(),
      encoded,
      reason:
          'Run: UPDATE_I18N=1 flutter test '
          'test/i18n/translation_catalog_test.dart',
    );
  });

  group('language catalogs', () {

    for (final language in AppLanguage.values.where((l) => l.usesCatalog)) {
      test('${language.code} translates every text, keeping placeholders', () {
        final path = TranslationCatalog.assetPath(language.code);
        expect(File(path).existsSync(), isTrue, reason: path);
        final source = _readJson(_sourcePath);
        final catalog = _readJson(path);

        final missing = source.keys
            .where((key) => (catalog[key] ?? '').trim().isEmpty)
            .toList();
        expect(missing, isEmpty, reason: '$path is missing translations');

        final stale = catalog.keys.where((key) => !source.containsKey(key));
        expect(stale, isEmpty, reason: '$path has keys no longer in the app');

        for (final entry in catalog.entries) {
          expect(
            _placeholders(entry.value),
            _placeholders(entry.key),
            reason: '$path: "${entry.key}"',
          );
        }
      });
    }
  });
}
