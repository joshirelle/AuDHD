import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The text of every language besides Filipino and English, keyed by the
/// English source text: `assets/i18n/<code>.json`.
///
/// Keyed by English so that the hundreds of `tr(filipino, english)` call
/// sites work in every language without being rewritten, and so that a
/// native speaker can review one plain file per language.
/// `tool/i18n/source.json` lists every key a catalog must translate.
class TranslationCatalog {
  const TranslationCatalog._();

  static Map<String, String> _entries = const {};
  static String? _loadedCode;

  /// Test hook: called with every English key looked up.
  @visibleForTesting
  static void Function(String english)? onLookup;

  static String assetPath(String code) => 'assets/i18n/$code.json';

  /// Loads the catalog for [code]. A missing or unreadable catalog leaves
  /// every text in English rather than breaking the app.
  static Future<void> load(String code) async {
    if (code == _loadedCode) return;
    try {
      final raw = await rootBundle.loadString(assetPath(code), cache: false);
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      _entries = decoded.map((key, value) => MapEntry(key, value as String));
    } catch (_) {
      _entries = const {};
    }
    _loadedCode = code;
  }

  /// Drops the loaded catalog, e.g. when switching to Filipino or English.
  static void clear() {
    _entries = const {};
    _loadedCode = null;
  }

  /// The translation of [english], or [english] itself when there is none.
  static String lookup(String english) {
    onLookup?.call(english);
    final translated = _entries[english];
    return translated == null || translated.isEmpty ? english : translated;
  }
}
