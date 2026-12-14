import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../data/services/hive_service.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../../widgets/app_branding_header.dart';
import '../../../widgets/community_link.dart';
import '../../../widgets/medical_disclaimer_sheet.dart';
import '../../home/widgets/thank_you_sheet.dart';
import '../../home/widgets/whats_new_sheet.dart';

enum OnboardingCopy {
  support,
  routine,
  sensory,
  milestones,
  reports;

  String title(AppLocalizations l10n) => switch (this) {
    support => l10n.onboardingSupportTitle,
    routine => l10n.onboardingRoutineTitle,
    sensory => l10n.onboardingSensoryTitle,
    milestones => l10n.onboardingMilestonesTitle,
    reports => l10n.onboardingReportsTitle,
  };

  String body(AppLocalizations l10n) => switch (this) {
    support => l10n.onboardingSupportBody,
    routine => l10n.onboardingRoutineBody,
    sensory => l10n.onboardingSensoryBody,
    milestones => l10n.onboardingMilestonesBody,
    reports => l10n.onboardingReportsBody,
  };

  List<String> highlights(AppLocalizations l10n) => switch (this) {
    support => [
      l10n.onboardingSupportOffline,
      l10n.onboardingSupportExplains,
      l10n.onboardingSupportObserve,
    ],
    routine => [
      l10n.onboardingRoutineVisualSchedule,
      l10n.onboardingRoutineCustom,
      l10n.onboardingRoutineFeelings,
    ],
    sensory => [
      l10n.onboardingSensoryProfile,
      l10n.onboardingSensoryActivities,
      l10n.onboardingSensoryIncidents,
    ],
    milestones => [
      l10n.onboardingMilestonesAreas,
      l10n.onboardingMilestonesStars,
      l10n.onboardingMilestonesRewards,
    ],
    reports => [
      l10n.onboardingReportsComplete,
      l10n.onboardingReportsOffline,
      l10n.onboardingReportsProtection,
    ],
  };
}

class OnboardingSlide {
  final IconData icon;
  final Color background;
  final Color iconColor;
  final OnboardingCopy copy;

  const OnboardingSlide({
    required this.icon,
    required this.background,
    required this.iconColor,
    required this.copy,
  });
}

class OnboardingScreen extends StatefulWidget {
  final VoidCallback onFinished;

  const OnboardingScreen({super.key, required this.onFinished});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<OnboardingSlide> _slides = [
    OnboardingSlide(
      icon: Icons.volunteer_activism_rounded,
      background: AppColors.mintGreen,
      iconColor: AppColors.logoGreen,
      copy: OnboardingCopy.support,
    ),
    OnboardingSlide(
      icon: Icons.checklist_rounded,
      background: AppColors.butterYellow,
      iconColor: AppColors.butterInk,
      copy: OnboardingCopy.routine,
    ),
    OnboardingSlide(
      icon: Icons.psychology_rounded,
      background: AppColors.skyBlue,
      iconColor: AppColors.skyInk,
      copy: OnboardingCopy.sensory,
    ),
    OnboardingSlide(
      icon: Icons.emoji_events_rounded,
      background: AppColors.coralPeach,
      iconColor: AppColors.coralInk,
      copy: OnboardingCopy.milestones,
    ),
    OnboardingSlide(
      icon: Icons.verified_user_rounded,
      background: AppColors.lavender,
      iconColor: AppColors.autismPurple,
      copy: OnboardingCopy.reports,
    ),
  ];

  final PageController _controller = PageController();
  int _currentIndex = 0;

  /// Ang paalalang pangkalusugan ang huling pahina, kaya isa itong dagdag sa
  /// bilang ng slide.
  int get _pageCount => _slides.length + 1;

  bool get _isDisclaimerPage => _currentIndex == _pageCount - 1;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    await HiveService.markSeen(HiveService.hasSeenOnboardingKey);
    await HiveService.markSeen(MedicalDisclaimerSheet.seenKey);
    // Bago sa kanya ang lahat, kaya walang saysay ang "ano ang bago" at ang
    // pasasalamat sa matagal nang gumagamit. Ang tour lang ang makikita niya.
    await HiveService.markSeen(WhatsNewSheet.seenKey);
    await HiveService.markSeen(ThankYouSheet.seenKey);
    widget.onFinished();
  }

  /// Nilalaktawan ang paglilibot sa mga tampok, hindi ang paalala.
  void _skipToDisclaimer() {
    _controller.animateToPage(
      _pageCount - 1,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOut,
    );
  }

  void _next() {
    if (_isDisclaimerPage) {
      _finish();
      return;
    }
    _controller.nextPage(
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _isDisclaimerPage;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: AppBrandingHeader(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 200),
                    opacity: isLast ? 0 : 1,
                    child: TextButton(
                      onPressed: isLast ? null : _skipToDisclaimer,
                      child: Text(
                        l10n.skip,
                        style: const TextStyle(
                          color: AppColors.textMuted,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Nunito',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pageCount,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemBuilder: (context, index) => index == _slides.length
                    ? _buildDisclaimerPage()
                    : _buildSlide(
                        _slides[index],
                        l10n: l10n,
                        // Huling slide ng tampok, hindi ang huling pahina —
                        // dito pa rin dapat lumabas ang imbitasyon sa grupo.
                        isLast: index == _slides.length - 1,
                      ),
              ),
            ),
            const SizedBox(height: 12),
            _buildIndicators(),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: SizedBox(
                height: 54,
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.logoGreen,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.button),
                    ),
                  ),
                  child: Text(
                    isLast
                        ? MedicalDisclaimerSheet.acknowledgeLabel(context)
                        : l10n.next,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surface,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSlide(
    OnboardingSlide slide, {
    required AppLocalizations l10n,
    required bool isLast,
  }) {
    // Mas mahaba na ang laman kaysa dati, kaya kailangang kayang mag-scroll
    // sa maiikling screen.
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(32, 8, 32, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 116,
              height: 116,
              decoration: BoxDecoration(
                color: slide.background,
                shape: BoxShape.circle,
              ),
              child: Icon(slide.icon, size: 52, color: slide.iconColor),
            ),
          ),
          const SizedBox(height: 28),
          Text(
            slide.copy.title(l10n),
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
              height: 1.25,
              fontFamily: 'Nunito',
            ),
          ),
          const SizedBox(height: 12),
          Text(
            slide.copy.body(l10n),
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.textMuted,
              height: 1.5,
              fontFamily: 'Nunito',
            ),
          ),
          const SizedBox(height: 20),
          for (final highlight in slide.copy.highlights(l10n)) ...[
            _buildHighlight(slide, highlight),
            const SizedBox(height: 10),
          ],
          // Sa dulo lang: bago nito, hindi pa alam ng magulang kung para saan
          // ang app na sasalihan niya ang grupo.
          if (isLast) ...[const SizedBox(height: 12), _buildCommunityInvite()],
        ],
      ),
    );
  }

  Widget _buildCommunityInvite() {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.tintWarm,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.groups_rounded,
                size: 20,
                color: AppColors.coralInk,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.onboardingCommunityMessage,
                  style: const TextStyle(
                    fontSize: 12.5,
                    height: 1.4,
                    color: AppColors.textDark,
                    fontFamily: 'Nunito',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => openAudhdGroup(context),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.coralInk,
                padding: EdgeInsets.zero,
              ),
              icon: const Icon(Icons.open_in_new_rounded, size: 15),
              label: Text(
                l10n.visitGroup,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                  fontFamily: 'Nunito',
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHighlight(OnboardingSlide slide, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 1),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: slide.background,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check_rounded, size: 13, color: slide.iconColor),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textDark,
              height: 1.4,
              fontWeight: FontWeight.w600,
              fontFamily: 'Nunito',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDisclaimerPage() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [MedicalDisclaimerBody()],
      ),
    );
  }

  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < _pageCount; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == _currentIndex ? 22 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == _currentIndex
                  ? AppColors.logoGreen
                  : AppColors.divider,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
