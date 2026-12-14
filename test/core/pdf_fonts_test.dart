import 'package:flutter_test/flutter_test.dart';
import 'package:kiko_app/core/i18n/language_controller.dart';
import 'package:kiko_app/core/services/pdf_fonts.dart';
import 'package:pdf/widgets.dart' as pw;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  tearDown(() => LanguageController.notifier.value = AppLanguage.english);

  const samples = {
    AppLanguage.chinese: '孩子的发展报告',
    AppLanguage.japanese: 'お子さまの発達レポート',
    AppLanguage.arabic: 'تقرير نمو الطفل',
    AppLanguage.dari: 'گزارش رشد کودک',
    AppLanguage.hindi: 'बच्चे की विकास रिपोर्ट',
    AppLanguage.russian: 'Отчёт о развитии ребёнка',
    AppLanguage.spanish: 'Informe del desarrollo del niño',
  };

  for (final entry in samples.entries) {
    test('a ${entry.key.name} PDF has a font for its text', () async {
      LanguageController.notifier.value = entry.key;
      final theme = await PdfFonts.theme();
      final document = pw.Document(theme: theme)
        ..addPage(
          pw.Page(
            textDirection: PdfFonts.direction,
            build: (_) => pw.Column(
              children: [
                pw.Text(entry.value),
                pw.Text(
                  entry.value,
                  style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                ),
              ],
            ),
          ),
        );

      final bytes = await document.save();
      expect(bytes, isNotEmpty);
    });
  }

  test('Arabic and Dari reports run right to left', () {
    LanguageController.notifier.value = AppLanguage.arabic;
    expect(PdfFonts.direction, pw.TextDirection.rtl);
    LanguageController.notifier.value = AppLanguage.dari;
    expect(PdfFonts.direction, pw.TextDirection.rtl);
    LanguageController.notifier.value = AppLanguage.japanese;
    expect(PdfFonts.direction, pw.TextDirection.ltr);
  });
}
