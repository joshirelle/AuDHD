import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../widgets/kiko_card.dart';
import '../../screening/screens/screening_home_screen.dart';
import '../../../core/i18n/language_controller.dart';

/// Idinisenyo para sa kalahating hanay ng grid sa home, katabi ng milestones card.
class ScreeningCard extends StatelessWidget {
  const ScreeningCard({super.key});

  @override
  Widget build(BuildContext context) {
    return KikoCard(
      backgroundColor: AppColors.mintGreen,
      padding: const EdgeInsets.all(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ScreeningHomeScreen()),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.quiz_rounded,
              color: AppColors.logoGreen,
              size: 28,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            tr('PAGSUSURI\n(SCREENING)', 'SCREENING'),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              fontFamily: 'Nunito',
              height: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            tr(
              'Alamin ang developmental milestone ng bata.',
              'Learn about your child\'s developmental milestones.',
            ),
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textDark,
              fontFamily: 'Nunito',
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
