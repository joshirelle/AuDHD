// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settings => 'Settings';

  @override
  String get languageAndCountry => 'Language and country';

  @override
  String get countrySetsLanguage =>
      'The country sets the app language to the mother tongue most people speak there. You can choose a different language below.';

  @override
  String get appLanguage => 'Language';

  @override
  String get country => 'Country';

  @override
  String get chooseOrSearchCountry => 'Choose or search a country';

  @override
  String get chooseCountryForGuides =>
      'Choose a country to show guides relevant to you.';

  @override
  String deviceSuggestion(String countryName) {
    return 'Device suggestion: $countryName. Select to confirm.';
  }

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get visitGroup => 'Visit the group';

  @override
  String get onboardingCommunityMessage =>
      'You are not alone — there is a group of parents going through this too.';

  @override
  String get onboardingSupportTitle => 'Support at\nHome';

  @override
  String get onboardingSupportBody =>
      'For parents who want to guide their child every day, even when a therapy center is far away or costly.';

  @override
  String get onboardingSupportOffline => 'Everything works without internet';

  @override
  String get onboardingSupportExplains => 'Every section explains what to do';

  @override
  String get onboardingSupportObserve =>
      'A way to observe, not a way to diagnose';

  @override
  String get onboardingRoutineTitle => 'Schedule and\nFeelings';

  @override
  String get onboardingRoutineBody =>
      'Show your child what comes next, and record how they feel today.';

  @override
  String get onboardingRoutineVisualSchedule =>
      'A visual schedule for daily routines';

  @override
  String get onboardingRoutineCustom => 'Add your own routines';

  @override
  String get onboardingRoutineFeelings => '16 feelings, one tap away';

  @override
  String get onboardingSensoryTitle => 'Sensory and\nBehavior';

  @override
  String get onboardingSensoryBody =>
      'Find out what sets off a meltdown, and which activities help your child.';

  @override
  String get onboardingSensoryProfile => 'A sensory profile across 5 senses';

  @override
  String get onboardingSensoryActivities => 'Home activities with a timer';

  @override
  String get onboardingSensoryIncidents => 'Incident notes using the ABC model';

  @override
  String get onboardingMilestonesTitle => 'Milestones\nand Stars';

  @override
  String get onboardingMilestonesBody =>
      'Track how your child grows, and turn each win into a real-life reward.';

  @override
  String get onboardingMilestonesAreas =>
      'Milestones across 4 areas of development';

  @override
  String get onboardingMilestonesStars => 'A star for every finished task';

  @override
  String get onboardingMilestonesRewards => 'You decide the rewards';

  @override
  String get onboardingReportsTitle => 'Reports and\nPrivacy';

  @override
  String get onboardingReportsBody =>
      'One PDF to bring to the consultation — and data that never leaves your phone.';

  @override
  String get onboardingReportsComplete =>
      'A complete report for the Developmental Pediatrician';

  @override
  String get onboardingReportsOffline => 'No account and no internet needed';

  @override
  String get onboardingReportsProtection => 'Protected by PIN or fingerprint';

  @override
  String get disclaimerTitle => 'An Important Health Note';

  @override
  String get disclaimerHeadline => 'This is not a replacement for a diagnosis.';

  @override
  String get disclaimerBody =>
      'The AuDHD app is a guide for support at home and is NOT a replacement for a formal diagnosis by a Developmental Pediatrician. A child can show signs like these without having that condition — or without having any condition at all. Please consult a professional for a proper assessment.';

  @override
  String get disclaimerScope =>
      'This is for any parent raising a child with special needs — autism, ADHD, speech delay, or no answer yet.';

  @override
  String get disclaimerAcknowledge => 'I Understand';

  @override
  String get homeTourStarsTitle => 'Kiko\'s stars';

  @override
  String get homeTourStarsBody =>
      'This goes up with every activity finished and milestone reached. Tap it to see the rewards you have set for your child.';

  @override
  String get homeTourQuickLinksTitle => 'Three quick buttons';

  @override
  String get homeTourQuickLinksBody =>
      'New shows what was added to the app. Group opens the parents\' Facebook. Rate opens the Play Store.';

  @override
  String get homeTourSectionsTitle => 'Five main sections';

  @override
  String get homeTourSectionsBody =>
      'Home for the summary, Schedule for your child\'s day, Play for things to do at home, Milestones for growth, and Profile for details and the PIN.';

  @override
  String get homeMoreTools => 'More tools';

  @override
  String welcomeBackNamed(String childName) {
    return 'We are here again for $childName.';
  }

  @override
  String get welcomeBack => 'We are here again for you.';

  @override
  String get homeParentTipLabel => 'For you today';

  @override
  String get homeLogMood => 'Log today\'s mood';

  @override
  String get homeTabHome => 'Home';

  @override
  String get homeTabSchedule => 'Schedule';

  @override
  String get homeTabPlay => 'Play';

  @override
  String get homeTabMilestones => 'Milestones';

  @override
  String get homeTabProfile => 'Profile';
}
