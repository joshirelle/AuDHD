// Lists the tr() calls the catalog cannot use: ones that interpolate a value
// (convert them to trArgs()) and ones whose text arrives through a variable.
//
//   dart run tool/i18n/extract.dart
//
// tool/i18n/source.json itself is written by
//   UPDATE_I18N=1 flutter test test/i18n/translation_catalog_test.dart
// because text inside enums and content lists can only be read by running it.
import 'dart:io';

import 'extractor.dart';

void main() {
  final root = Directory.current.path;
  final result = extract(root);

  if (result.interpolated.isNotEmpty) {
    stderr.writeln(
      'These tr() calls interpolate a value; use trArgs() with {name} '
      'placeholders instead:',
    );
    for (final call in result.interpolated) {
      stderr.writeln('  $call');
    }
    exitCode = 1;
  }

  stdout.writeln('${result.strings.length} literal strings found.');
  stdout.writeln(
    '${result.dynamicCalls.length} tr() calls take non-literal text '
    '(collected at runtime by the catalog test):',
  );
  for (final call in result.dynamicCalls) {
    stdout.writeln('  $call');
  }
}
