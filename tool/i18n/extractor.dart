// Collects every English source string that `tr()` and `trArgs()` can show,
// plus the translatable fields of the content JSON files. The result is the
// list that each language catalog in `assets/i18n/` must translate.
//
// Kept outside `lib/` because the app never runs it; the tests import it to
// make sure `assets/i18n/source.json` matches the code.
import 'dart:convert';
import 'dart:io';

/// One `tr()` call whose arguments are not plain string literals, such as
/// `tr(activity.titleTagalog, activity.titleEnglish)`. Its text comes from
/// somewhere else (usually a JSON asset) and must be extracted from there.
class DynamicCall {
  DynamicCall(this.file, this.line);
  final String file;
  final int line;
  @override
  String toString() => '$file:$line';
}

/// A literal `tr()` argument that interpolates a value. The lookup key would
/// change at runtime, so these must use `trArgs()` with `{name}` placeholders.
class InterpolatedCall {
  InterpolatedCall(this.file, this.line);
  final String file;
  final int line;
  @override
  String toString() => '$file:$line';
}

class ExtractionResult {
  /// English source → Filipino version, as context for translators.
  final Map<String, String> strings = {};
  final List<DynamicCall> dynamicCalls = [];
  final List<InterpolatedCall> interpolated = [];

  void add(String english, String filipino) {
    if (english.trim().isEmpty) return;
    strings.putIfAbsent(english, () => filipino);
  }
}

/// Content JSON fields that are shown through `tr()`/`trList()`, as
/// English field → Filipino field. Screening questions (M-CHAT, Vanderbilt)
/// are deliberately absent: only official translations may be used there.
const Map<String, Map<String, String>> contentFields = {
  'assets/data/sensory_activities.json': {
    'titleEnglish': 'titleTagalog',
    'descriptionEnglish': 'descriptionTagalog',
    'safetyNoteEnglish': 'safetyNoteTagalog',
    'stepByStepEnglish': 'stepByStepTagalog',
    'materialsNeededEnglish': 'materialsNeeded',
  },
};

ExtractionResult extract(String projectRoot) {
  final result = ExtractionResult();
  final libDir = Directory('$projectRoot/lib');
  final files =
      libDir
          .listSync(recursive: true)
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'))
          .where((f) => !f.path.contains('/l10n/generated/'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  for (final file in files) {
    final relative = file.path.substring(projectRoot.length + 1);
    extractFromSource(file.readAsStringSync(), relative, result);
  }

  contentFields.forEach((path, fields) {
    final items =
        jsonDecode(File('$projectRoot/$path').readAsStringSync())
            as List<dynamic>;
    for (final item in items.cast<Map<String, dynamic>>()) {
      fields.forEach((englishField, filipinoField) {
        final english = item[englishField];
        final filipino = item[filipinoField];
        if (english is String) {
          result.add(english, filipino is String ? filipino : '');
        } else if (english is List) {
          final fil = filipino is List ? filipino : const [];
          for (var i = 0; i < english.length; i++) {
            result.add(
              english[i] as String,
              i < fil.length ? fil[i] as String : '',
            );
          }
        }
      });
    }
  });

  return result;
}

final RegExp _callStart = RegExp(r'(?<![\w.$])(tr|trArgs)\(');

void extractFromSource(String source, String file, ExtractionResult result) {
  for (final match in _callStart.allMatches(source)) {
    if (_insideCommentOrString(source, match.start)) continue;
    final line = '\n'.allMatches(source.substring(0, match.start)).length + 1;
    final parser = _Parser(source, match.end);

    final start = parser.i;
    var fil = parser.stringSequence();
    if (fil == null) {
      // `tr(storedValue, 'English')`: the English key can still be read.
      parser
        ..i = start
        ..skipExpression();
      fil = _Literal('', false);
    }
    if (!parser.expect(',')) {
      result.dynamicCalls.add(DynamicCall(file, line));
      continue;
    }
    final eng = parser.stringSequence();
    if (eng == null) {
      result.dynamicCalls.add(DynamicCall(file, line));
      continue;
    }
    if (fil.interpolated || eng.interpolated) {
      result.interpolated.add(InterpolatedCall(file, line));
      continue;
    }
    result.add(eng.value, fil.value);
  }
}

/// Rough check that skips `tr(` inside `//` comments and doc comments.
bool _insideCommentOrString(String source, int offset) {
  final lineStart = source.lastIndexOf('\n', offset - 1) + 1;
  final before = source.substring(lineStart, offset);
  return before.contains('//');
}

class _Literal {
  _Literal(this.value, this.interpolated);
  final String value;
  final bool interpolated;
}

class _Parser {
  _Parser(this.s, this.i);
  final String s;
  int i;

  void _skip() {
    while (i < s.length) {
      final c = s[i];
      if (c == ' ' || c == '\n' || c == '\r' || c == '\t') {
        i++;
      } else if (s.startsWith('//', i)) {
        final end = s.indexOf('\n', i);
        i = end == -1 ? s.length : end + 1;
      } else if (s.startsWith('/*', i)) {
        final end = s.indexOf('*/', i);
        i = end == -1 ? s.length : end + 2;
      } else {
        break;
      }
    }
  }

  /// Moves past one argument expression, up to the next top-level `,` or
  /// the closing `)`. Strings are skipped whole so their commas don't count.
  void skipExpression() {
    var depth = 0;
    while (i < s.length) {
      final c = s[i];
      if (c == "'" ||
          c == '"' ||
          (c == 'r' &&
              i + 1 < s.length &&
              (s[i + 1] == "'" || s[i + 1] == '"'))) {
        if (_string() != null) continue;
      }
      if (c == '(' || c == '[' || c == '{') depth++;
      if (c == ')' || c == ']' || c == '}') {
        if (depth == 0) return;
        depth--;
      }
      if (c == ',' && depth == 0) return;
      i++;
    }
  }

  bool expect(String token) {
    _skip();
    if (s.startsWith(token, i)) {
      i += token.length;
      return true;
    }
    return false;
  }

  /// Adjacent string literals, e.g. `'a ' 'b'`. Returns null when the
  /// argument is anything else (a variable, a call, a ternary…).
  _Literal? stringSequence() {
    final buffer = StringBuffer();
    var interpolated = false;
    var count = 0;
    while (true) {
      _skip();
      final literal = _string();
      if (literal == null) break;
      buffer.write(literal.value);
      interpolated |= literal.interpolated;
      count++;
    }
    if (count == 0) return null;
    _skip();
    // The argument must end here; `'a' + b` or `'a'.toUpperCase()` is dynamic.
    if (i < s.length && s[i] != ',' && s[i] != ')') return null;
    return _Literal(buffer.toString(), interpolated);
  }

  _Literal? _string() {
    var raw = false;
    var j = i;
    if (j < s.length && s[j] == 'r') {
      raw = true;
      j++;
    }
    if (j >= s.length || (s[j] != "'" && s[j] != '"')) return null;
    final quote = s.startsWith("'''", j)
        ? "'''"
        : s.startsWith('"""', j)
        ? '"""'
        : s[j];
    j += quote.length;
    final buffer = StringBuffer();
    var interpolated = false;
    while (j < s.length) {
      if (s.startsWith(quote, j)) {
        i = j + quote.length;
        return _Literal(buffer.toString(), interpolated);
      }
      final c = s[j];
      if (!raw && c == r'\') {
        final next = s[j + 1];
        switch (next) {
          case 'n':
            buffer.write('\n');
          case 't':
            buffer.write('\t');
          case 'r':
            buffer.write('\r');
          case 'u':
            if (s[j + 2] == '{') {
              final end = s.indexOf('}', j);
              buffer.writeCharCode(
                int.parse(s.substring(j + 3, end), radix: 16),
              );
              j = end + 1;
              continue;
            }
            buffer.writeCharCode(
              int.parse(s.substring(j + 2, j + 6), radix: 16),
            );
            j += 6;
            continue;
          default:
            buffer.write(next);
        }
        j += 2;
        continue;
      }
      if (!raw && c == r'$') {
        interpolated = true;
        if (s[j + 1] == '{') {
          var depth = 0;
          while (j < s.length) {
            if (s[j] == '{') depth++;
            if (s[j] == '}') {
              depth--;
              if (depth == 0) break;
            }
            j++;
          }
          j++;
        } else {
          j++;
          while (j < s.length && RegExp(r'[\w]').hasMatch(s[j])) {
            j++;
          }
        }
        buffer.write('{?}');
        continue;
      }
      buffer.write(c);
      j++;
    }
    return null;
  }
}
