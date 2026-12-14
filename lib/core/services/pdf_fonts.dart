import 'package:flutter/services.dart';
import 'package:pdf/widgets.dart' as pw;

import '../i18n/language_controller.dart';

/// Fonts for every PDF report, so the report is readable in the parent's
/// language. The PDF's built-in Helvetica only has Latin letters.
///
/// Nunito covers Latin, Vietnamese and Cyrillic; the Noto fonts in
/// `assets/fonts/pdf/` add Arabic script (Arabic, Dari), Devanagari (Hindi),
/// Chinese and Japanese. The CJK fonts are large, so they are only loaded
/// for a Chinese or Japanese report.
class PdfFonts {
  const PdfFonts._();

  static pw.ThemeData? _theme;
  static AppLanguage? _themeLanguage;

  /// Japanese uses its own font: the same characters are drawn differently
  /// in Chinese and Japanese.
  static String? _cjkFontFor(AppLanguage language) => switch (language) {
    AppLanguage.chinese => 'assets/fonts/pdf/NotoSansSC-Regular.ttf',
    AppLanguage.japanese => 'assets/fonts/pdf/NotoSansJP-Regular.ttf',
    _ => null,
  };

  static Future<pw.Font> _load(String path) async =>
      pw.Font.ttf(await rootBundle.load(path));

  static Future<pw.ThemeData> theme() async {
    final language = LanguageController.current;
    final cached = _theme;
    if (cached != null && _themeLanguage == language) return cached;

    final cjk = _cjkFontFor(language);
    final fallback = [
      if (cjk != null) await _load(cjk),
      await _load('assets/fonts/pdf/NotoSansArabic-Regular.ttf'),
      await _load('assets/fonts/pdf/NotoSansDevanagari-Regular.ttf'),
    ];
    final theme = pw.ThemeData.withFont(
      base: await _load('assets/fonts/Nunito-Regular.ttf'),
      bold: await _load('assets/fonts/Nunito-Bold.ttf'),
      fontFallback: fallback,
    );
    _themeLanguage = language;
    return _theme = theme;
  }

  /// Right-to-left for Arabic and Dari, so lines start at the right.
  static pw.TextDirection get direction => switch (LanguageController.current) {
    AppLanguage.arabic || AppLanguage.dari => pw.TextDirection.rtl,
    _ => pw.TextDirection.ltr,
  };
}
