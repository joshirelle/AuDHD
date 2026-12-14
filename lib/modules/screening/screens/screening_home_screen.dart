import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/services/hive_service.dart';
import '../../profile/child_editor_dialog.dart';
import '../../../widgets/screening_attribution.dart';
import '../../../widgets/screening_disclaimer.dart';
import 'screening_age_gate.dart';
import 'screening_history_screen.dart';
import 'adhd_screening_screen.dart';
import 'mchat_screening_screen.dart';
import '../../../core/i18n/language_controller.dart';

class ScreeningHomeScreen extends StatelessWidget {
  const ScreeningHomeScreen({super.key});

  /// Walang mailalagay na pangalan o edad sa ulat kung walang naitalang bata, kaya rito huminto.
  Future<bool> _ensureChildProfile(BuildContext context) async {
    if (HiveService.getChildProfile() != null) return true;

    final added = await ChildEditorDialog.show(context);
    return added == true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(tr('Mga Pagsusuri', 'Screenings')),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textDark,
        elevation: 0,
      ),
      backgroundColor: AppColors.background,
      // ListView, hindi Column: hindi kasya ang disclaimer at atribusyon
      // kasama ang tatlong card sa maiikling screen.
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          const ScreeningDisclaimer(),
          const SizedBox(height: 20),
          // 1. M-CHAT-R Screening Card (dadaan muna sa Age Check)
          _buildOptionCard(
            context,
            title: tr(
              'M-CHAT-R na Screening para sa Autism',
              'M-CHAT-R Autism Screening',
            ),
            subtitle: tr(
              'Para sa mga batang 16–30 buwang gulang',
              'For children 16–30 months old',
            ),
            icon: Icons.child_care_rounded,
            color: AppColors.logoGreen,
            onTap: () async {
              if (!await _ensureChildProfile(context)) return;
              if (!context.mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ScreeningAgeGate(
                    instrumentName: 'M-CHAT-R',
                    rangeDescription: tr(
                      'Ang M-CHAT-R/F ay idinisenyo para sa mga batang 16 '
                          'hanggang 30 buwang gulang (1.3 hanggang 2.5 taon).',
                      'The M-CHAT-R/F is designed for children 16 to 30 '
                          'months old (1.3 to 2.5 years).',
                    ),
                    minMonths: 16,
                    maxMonths: 30,
                    belowRangeAdvice: tr(
                      'Masyado pang bata para sa M-CHAT. Inirerekomendang '
                          'sumubok ulit kapag 16 buwan na.',
                      'Too young for the M-CHAT. We recommend trying again '
                          'at 16 months.',
                    ),
                    aboveRangeAdvice: tr(
                      'Lagpas na sa 30 buwan. Maaari pa rin itong gamitin, '
                          'pero mas mabuti ang direktang konsulta sa '
                          'Developmental Pediatrician.',
                      'Older than 30 months. It can still be used, but a '
                          'direct consultation with a Developmental '
                          'Pediatrician is better.',
                    ),
                    screeningBuilder: (context) => const MChatScreeningScreen(),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),

          // 2. Vanderbilt ADHD Screening Card
          _buildOptionCard(
            context,
            title: tr(
              'Vanderbilt na Screening para sa ADHD',
              'Vanderbilt ADHD Screening',
            ),
            subtitle: tr(
              'Para sa mga batang 4 na taon pataas',
              'For children 4 years and older',
            ),
            icon: Icons.psychology_rounded,
            color: AppColors.vanderbiltBlue,
            onTap: () async {
              if (!await _ensureChildProfile(context)) return;
              if (!context.mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ScreeningAgeGate(
                    instrumentName: 'Vanderbilt',
                    rangeDescription: tr(
                      'Ang NICHQ Vanderbilt ay idinisenyo para sa mga '
                          'batang 4 na taon pataas (48 buwan pataas).',
                      'The NICHQ Vanderbilt is designed for children 4 '
                          'years and older (48 months and up).',
                    ),
                    minMonths: 48,
                    maxMonths: null,
                    belowRangeAdvice: tr(
                      'Masyado pang bata para sa Vanderbilt. Mahirap '
                          'tiyakin ang mga sintomas ng ADHD bago mag-4 na '
                          'taon, kaya maaaring hindi maaasahan ang resulta.',
                      'Too young for the Vanderbilt. ADHD symptoms are hard '
                          'to confirm before age 4, so the result may not be '
                          'reliable.',
                    ),
                    aboveRangeAdvice: '',
                    screeningBuilder: (context) => const ADHDScreeningScreen(),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),

          // 3. Screening History Card
          _buildOptionCard(
            context,
            title: tr('Tala ng mga Nakaraang Test', 'Past Test Records'),
            subtitle: tr(
              'Tingnan ang nakalipas na M-CHAT scores sa Hive',
              'See past M-CHAT scores saved in the app',
            ),
            icon: Icons.history_rounded,
            color: AppColors.historyPurple,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ScreeningHistoryScreen(),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const ScreeningCopyright(),
        ],
      ),
    );
  }

  Widget _buildOptionCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 2,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: color.withValues(alpha: 0.15),
                child: Icon(icon, color: color, size: 30),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
