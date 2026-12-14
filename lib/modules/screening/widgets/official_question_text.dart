import '../../../core/i18n/language_controller.dart';

/// Ang teksto ng tanong ng M-CHAT o Vanderbilt na ipapakita.
///
/// Validated na instrumento ang dalawang ito: binabago ng sariling salin ang
/// kahulugan ng tanong, at may lisensya ang mga opisyal na salin. Kaya hindi
/// sila dumadaan sa catalog. Filipino ay may Tagalog at English sa ilalim;
/// ang ibang wika ay English lang, na may paliwanag kung bakit.
class OfficialQuestionText {
  const OfficialQuestionText._({
    required this.question,
    required this.secondary,
    required this.example,
    required this.note,
  });

  factory OfficialQuestionText.choose({
    required String tagalog,
    required String english,
    required String exampleTagalog,
  }) {
    if (LanguageController.isFilipino) {
      return OfficialQuestionText._(
        question: tagalog,
        secondary: english,
        example: exampleTagalog,
        note: null,
      );
    }
    return OfficialQuestionText._(
      question: english,
      secondary: '',
      // Tagalog lang ang mga halimbawa; hindi bahagi ng opisyal na tanong.
      example: '',
      note: LanguageController.current.usesCatalog ? englishOnlyNote : null,
    );
  }

  final String question;
  final String secondary;
  final String example;
  final String? note;

  static String get englishOnlyNote => tr(
    'Nasa English ang mga tanong na ito dahil wala pa sa app ang opisyal na '
        'salin nito sa iyong wika.',
    'These questions are in English because the app does not have the '
        'official translation for your language yet.',
  );
}
