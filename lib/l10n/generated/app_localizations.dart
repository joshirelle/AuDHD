import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fa', 'AF'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('ja'),
    Locale('pt'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @languageAndCountry.
  ///
  /// In en, this message translates to:
  /// **'Language and country'**
  String get languageAndCountry;

  /// No description provided for @countrySetsLanguage.
  ///
  /// In en, this message translates to:
  /// **'The country sets the app language to the mother tongue most people speak there. You can choose a different language below.'**
  String get countrySetsLanguage;

  /// Label of the language dropdown in Settings.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get appLanguage;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @chooseOrSearchCountry.
  ///
  /// In en, this message translates to:
  /// **'Choose or search a country'**
  String get chooseOrSearchCountry;

  /// No description provided for @chooseCountryForGuides.
  ///
  /// In en, this message translates to:
  /// **'Choose a country to show guides relevant to you.'**
  String get chooseCountryForGuides;

  /// A device-region suggestion that the user must confirm.
  ///
  /// In en, this message translates to:
  /// **'Device suggestion: {countryName}. Select to confirm.'**
  String deviceSuggestion(String countryName);

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @visitGroup.
  ///
  /// In en, this message translates to:
  /// **'Visit the group'**
  String get visitGroup;

  /// No description provided for @onboardingCommunityMessage.
  ///
  /// In en, this message translates to:
  /// **'You are not alone — there is a group of parents going through this too.'**
  String get onboardingCommunityMessage;

  /// No description provided for @onboardingSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support at\nHome'**
  String get onboardingSupportTitle;

  /// No description provided for @onboardingSupportBody.
  ///
  /// In en, this message translates to:
  /// **'For parents who want to guide their child every day, even when a therapy center is far away or costly.'**
  String get onboardingSupportBody;

  /// No description provided for @onboardingSupportOffline.
  ///
  /// In en, this message translates to:
  /// **'Everything works without internet'**
  String get onboardingSupportOffline;

  /// No description provided for @onboardingSupportExplains.
  ///
  /// In en, this message translates to:
  /// **'Every section explains what to do'**
  String get onboardingSupportExplains;

  /// No description provided for @onboardingSupportObserve.
  ///
  /// In en, this message translates to:
  /// **'A way to observe, not a way to diagnose'**
  String get onboardingSupportObserve;

  /// No description provided for @onboardingRoutineTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule and\nFeelings'**
  String get onboardingRoutineTitle;

  /// No description provided for @onboardingRoutineBody.
  ///
  /// In en, this message translates to:
  /// **'Show your child what comes next, and record how they feel today.'**
  String get onboardingRoutineBody;

  /// No description provided for @onboardingRoutineVisualSchedule.
  ///
  /// In en, this message translates to:
  /// **'A visual schedule for daily routines'**
  String get onboardingRoutineVisualSchedule;

  /// No description provided for @onboardingRoutineCustom.
  ///
  /// In en, this message translates to:
  /// **'Add your own routines'**
  String get onboardingRoutineCustom;

  /// No description provided for @onboardingRoutineFeelings.
  ///
  /// In en, this message translates to:
  /// **'16 feelings, one tap away'**
  String get onboardingRoutineFeelings;

  /// No description provided for @onboardingSensoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Sensory and\nBehavior'**
  String get onboardingSensoryTitle;

  /// No description provided for @onboardingSensoryBody.
  ///
  /// In en, this message translates to:
  /// **'Find out what sets off a meltdown, and which activities help your child.'**
  String get onboardingSensoryBody;

  /// No description provided for @onboardingSensoryProfile.
  ///
  /// In en, this message translates to:
  /// **'A sensory profile across 5 senses'**
  String get onboardingSensoryProfile;

  /// No description provided for @onboardingSensoryActivities.
  ///
  /// In en, this message translates to:
  /// **'Home activities with a timer'**
  String get onboardingSensoryActivities;

  /// No description provided for @onboardingSensoryIncidents.
  ///
  /// In en, this message translates to:
  /// **'Incident notes using the ABC model'**
  String get onboardingSensoryIncidents;

  /// No description provided for @onboardingMilestonesTitle.
  ///
  /// In en, this message translates to:
  /// **'Milestones\nand Stars'**
  String get onboardingMilestonesTitle;

  /// No description provided for @onboardingMilestonesBody.
  ///
  /// In en, this message translates to:
  /// **'Track how your child grows, and turn each win into a real-life reward.'**
  String get onboardingMilestonesBody;

  /// No description provided for @onboardingMilestonesAreas.
  ///
  /// In en, this message translates to:
  /// **'Milestones across 4 areas of development'**
  String get onboardingMilestonesAreas;

  /// No description provided for @onboardingMilestonesStars.
  ///
  /// In en, this message translates to:
  /// **'A star for every finished task'**
  String get onboardingMilestonesStars;

  /// No description provided for @onboardingMilestonesRewards.
  ///
  /// In en, this message translates to:
  /// **'You decide the rewards'**
  String get onboardingMilestonesRewards;

  /// No description provided for @onboardingReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reports and\nPrivacy'**
  String get onboardingReportsTitle;

  /// No description provided for @onboardingReportsBody.
  ///
  /// In en, this message translates to:
  /// **'One PDF to bring to the consultation — and data that never leaves your phone.'**
  String get onboardingReportsBody;

  /// No description provided for @onboardingReportsComplete.
  ///
  /// In en, this message translates to:
  /// **'A complete report for the Developmental Pediatrician'**
  String get onboardingReportsComplete;

  /// No description provided for @onboardingReportsOffline.
  ///
  /// In en, this message translates to:
  /// **'No account and no internet needed'**
  String get onboardingReportsOffline;

  /// No description provided for @onboardingReportsProtection.
  ///
  /// In en, this message translates to:
  /// **'Protected by PIN or fingerprint'**
  String get onboardingReportsProtection;

  /// No description provided for @disclaimerTitle.
  ///
  /// In en, this message translates to:
  /// **'An Important Health Note'**
  String get disclaimerTitle;

  /// No description provided for @disclaimerHeadline.
  ///
  /// In en, this message translates to:
  /// **'This is not a replacement for a diagnosis.'**
  String get disclaimerHeadline;

  /// No description provided for @disclaimerBody.
  ///
  /// In en, this message translates to:
  /// **'The AuDHD app is a guide for support at home and is NOT a replacement for a formal diagnosis by a Developmental Pediatrician. A child can show signs like these without having that condition — or without having any condition at all. Please consult a professional for a proper assessment.'**
  String get disclaimerBody;

  /// No description provided for @disclaimerScope.
  ///
  /// In en, this message translates to:
  /// **'This is for any parent raising a child with special needs — autism, ADHD, speech delay, or no answer yet.'**
  String get disclaimerScope;

  /// No description provided for @disclaimerAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'I Understand'**
  String get disclaimerAcknowledge;

  /// No description provided for @homeTourStarsTitle.
  ///
  /// In en, this message translates to:
  /// **'Kiko\'s stars'**
  String get homeTourStarsTitle;

  /// No description provided for @homeTourStarsBody.
  ///
  /// In en, this message translates to:
  /// **'This goes up with every activity finished and milestone reached. Tap it to see the rewards you have set for your child.'**
  String get homeTourStarsBody;

  /// No description provided for @homeTourQuickLinksTitle.
  ///
  /// In en, this message translates to:
  /// **'Three quick buttons'**
  String get homeTourQuickLinksTitle;

  /// No description provided for @homeTourQuickLinksBody.
  ///
  /// In en, this message translates to:
  /// **'New shows what was added to the app. Group opens the parents\' Facebook. Rate opens the Play Store.'**
  String get homeTourQuickLinksBody;

  /// No description provided for @homeTourSectionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Five main sections'**
  String get homeTourSectionsTitle;

  /// No description provided for @homeTourSectionsBody.
  ///
  /// In en, this message translates to:
  /// **'Home for the summary, Schedule for your child\'s day, Play for things to do at home, Milestones for growth, and Profile for details and the PIN.'**
  String get homeTourSectionsBody;

  /// No description provided for @homeMoreTools.
  ///
  /// In en, this message translates to:
  /// **'More tools'**
  String get homeMoreTools;

  /// No description provided for @welcomeBackNamed.
  ///
  /// In en, this message translates to:
  /// **'We are here again for {childName}.'**
  String welcomeBackNamed(String childName);

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'We are here again for you.'**
  String get welcomeBack;

  /// No description provided for @homeParentTipLabel.
  ///
  /// In en, this message translates to:
  /// **'For you today'**
  String get homeParentTipLabel;

  /// No description provided for @homeLogMood.
  ///
  /// In en, this message translates to:
  /// **'Log today\'s mood'**
  String get homeLogMood;

  /// No description provided for @homeTabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTabHome;

  /// No description provided for @homeTabSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get homeTabSchedule;

  /// No description provided for @homeTabPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get homeTabPlay;

  /// No description provided for @homeTabMilestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get homeTabMilestones;

  /// No description provided for @homeTabProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get homeTabProfile;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'hi',
    'id',
    'ja',
    'pt',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'fa':
      {
        switch (locale.countryCode) {
          case 'AF':
            return AppLocalizationsFaAf();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'ja':
      return AppLocalizationsJa();
    case 'pt':
      return AppLocalizationsPt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
