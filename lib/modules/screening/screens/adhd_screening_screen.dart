import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/i18n/language_controller.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/adhd_question.dart';
import '../widgets/official_question_text.dart';
import '../widgets/screening_category.dart';
import '../widgets/screening_question_view.dart';
import 'adhd_result_screen.dart';

class ADHDScreeningScreen extends StatefulWidget {
  const ADHDScreeningScreen({super.key});

  @override
  State<ADHDScreeningScreen> createState() => _ADHDScreeningScreenState();
}

class _ADHDScreeningScreenState extends State<ADHDScreeningScreen> {
  final Map<String, int> _scores = {}; // 0 = Kailanman ... 3 = Palagi
  List<ADHDQuestion> _questions = [];
  int _currentIndex = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    final String response = await rootBundle.loadString(
      'assets/json/vanderbilt_questions.json',
    );
    final List<dynamic> data = json.decode(response);
    setState(() {
      _questions = data.map((json) => ADHDQuestion.fromJson(json)).toList();
      _isLoading = false;
    });
  }

  void _answerQuestion(int score) {
    final currentQ = _questions[_currentIndex];
    _scores[currentQ.id] = score;

    if (_currentIndex < _questions.length - 1) {
      setState(() => _currentIndex++);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) =>
              ADHDResultScreen(questions: _questions, userAnswers: _scores),
        ),
      );
    }
  }

  void _goBack() {
    if (_currentIndex > 0) {
      setState(() => _currentIndex--);
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.logoGreen),
        ),
      );
    }

    final currentQ = _questions[_currentIndex];
    final selected = _scores[currentQ.id];
    final text = OfficialQuestionText.choose(
      tagalog: currentQ.textTagalog,
      english: currentQ.textEnglish,
      exampleTagalog: currentQ.exampleTagalog,
    );

    return ScreeningQuestionView(
      currentIndex: _currentIndex,
      totalCount: _questions.length,
      tagLabel: trArgs(
        'TANONG #{number}  \u2022  {category}',
        'QUESTION #{number}  \u2022  {category}',
        {
          'number': currentQ.number,
          'category': currentQ.category.toUpperCase(),
        },
      ),
      category: ScreeningCategory.forVanderbilt(currentQ.category),
      questionText: text.question,
      questionEnglish: text.secondary,
      example: text.example,
      note: text.note,
      onBack: _goBack,
      choices: [
        ScreeningChoice(
          label: tr('Hindi Kailanman', 'Never'),
          color: AppColors.mintGreen,
          textColor: AppColors.mintInk,
          isSelected: selected == 0,
          onPressed: () => _answerQuestion(0),
        ),
        ScreeningChoice(
          label: tr('Minsan', 'Occasionally'),
          color: AppColors.skyBlue,
          textColor: AppColors.skyInk,
          isSelected: selected == 1,
          onPressed: () => _answerQuestion(1),
        ),
        ScreeningChoice(
          label: tr('Madalas', 'Often'),
          color: AppColors.butterYellow,
          textColor: AppColors.butterInk,
          isSelected: selected == 2,
          onPressed: () => _answerQuestion(2),
        ),
        ScreeningChoice(
          label: tr('Palagi', 'Very Often'),
          color: AppColors.coralPeach,
          textColor: AppColors.coralInk,
          isSelected: selected == 3,
          onPressed: () => _answerQuestion(3),
        ),
      ],
    );
  }
}
