// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settings => 'Paramètres';

  @override
  String get languageAndCountry => 'Langue et pays';

  @override
  String get countrySetsLanguage =>
      'Le pays définit la langue de l\'application selon la langue maternelle la plus parlée là-bas. Vous pouvez choisir une autre langue ci-dessous.';

  @override
  String get appLanguage => 'Langue';

  @override
  String get country => 'Pays';

  @override
  String get chooseOrSearchCountry => 'Choisissez ou recherchez un pays';

  @override
  String get chooseCountryForGuides =>
      'Choisissez un pays pour afficher les guides qui vous concernent.';

  @override
  String deviceSuggestion(String countryName) {
    return 'Suggestion de l\'appareil : $countryName. Sélectionnez pour confirmer.';
  }

  @override
  String get skip => 'Passer';

  @override
  String get next => 'Suivant';

  @override
  String get visitGroup => 'Voir le groupe';

  @override
  String get onboardingCommunityMessage =>
      'Vous n\'êtes pas seul — il existe un groupe de parents qui vivent la même chose.';

  @override
  String get onboardingSupportTitle => 'Soutien à\nla maison';

  @override
  String get onboardingSupportBody =>
      'Pour les parents qui veulent accompagner leur enfant au quotidien, même quand un centre de thérapie est loin ou coûteux.';

  @override
  String get onboardingSupportOffline => 'Tout fonctionne sans internet';

  @override
  String get onboardingSupportExplains => 'Chaque section explique quoi faire';

  @override
  String get onboardingSupportObserve =>
      'Un outil pour observer, pas pour diagnostiquer';

  @override
  String get onboardingRoutineTitle => 'Planning et\némotions';

  @override
  String get onboardingRoutineBody =>
      'Montrez à votre enfant ce qui vient ensuite, et notez comment il se sent aujourd\'hui.';

  @override
  String get onboardingRoutineVisualSchedule =>
      'Un planning visuel pour les routines du quotidien';

  @override
  String get onboardingRoutineCustom => 'Ajoutez vos propres routines';

  @override
  String get onboardingRoutineFeelings => '16 émotions, en un geste';

  @override
  String get onboardingSensoryTitle => 'Sens et\ncomportement';

  @override
  String get onboardingSensoryBody =>
      'Découvrez ce qui déclenche une crise, et quelles activités aident votre enfant.';

  @override
  String get onboardingSensoryProfile => 'Un profil sensoriel sur 5 sens';

  @override
  String get onboardingSensoryActivities =>
      'Des activités à la maison avec minuteur';

  @override
  String get onboardingSensoryIncidents =>
      'Des notes d\'incidents selon le modèle ABC';

  @override
  String get onboardingMilestonesTitle => 'Étapes\net étoiles';

  @override
  String get onboardingMilestonesBody =>
      'Suivez la croissance de votre enfant, et transformez chaque réussite en vraie récompense.';

  @override
  String get onboardingMilestonesAreas =>
      'Des étapes du développement dans 4 domaines';

  @override
  String get onboardingMilestonesStars =>
      'Une étoile pour chaque tâche terminée';

  @override
  String get onboardingMilestonesRewards =>
      'C\'est vous qui choisissez les récompenses';

  @override
  String get onboardingReportsTitle => 'Rapports et\nconfidentialité';

  @override
  String get onboardingReportsBody =>
      'Un seul PDF à apporter à la consultation — et des données qui ne quittent jamais votre téléphone.';

  @override
  String get onboardingReportsComplete =>
      'Un rapport complet pour le pédiatre du développement';

  @override
  String get onboardingReportsOffline => 'Ni compte ni internet nécessaires';

  @override
  String get onboardingReportsProtection =>
      'Protégé par PIN ou empreinte digitale';

  @override
  String get disclaimerTitle => 'Une remarque importante sur la santé';

  @override
  String get disclaimerHeadline => 'Ceci ne remplace pas un diagnostic.';

  @override
  String get disclaimerBody =>
      'L\'application AuDHD est un guide de soutien à la maison et NE remplace PAS un diagnostic officiel posé par un pédiatre du développement. Un enfant peut montrer des signes comme ceux-ci sans avoir ce trouble — ou sans avoir aucun trouble. Veuillez consulter un professionnel pour une évaluation adaptée.';

  @override
  String get disclaimerScope =>
      'Elle s\'adresse à tout parent qui élève un enfant ayant des besoins particuliers — autisme, TDAH, retard de langage, ou pas encore de réponse.';

  @override
  String get disclaimerAcknowledge => 'J\'ai compris';

  @override
  String get homeTourStarsTitle => 'Les étoiles de Kiko';

  @override
  String get homeTourStarsBody =>
      'Ce compteur augmente à chaque activité terminée et à chaque étape du développement atteinte. Appuyez dessus pour voir les récompenses que vous avez prévues pour votre enfant.';

  @override
  String get homeTourQuickLinksTitle => 'Trois boutons rapides';

  @override
  String get homeTourQuickLinksBody =>
      'Nouveautés montre ce qui a été ajouté à l\'application. Groupe ouvre le Facebook des parents. Noter ouvre le Play Store.';

  @override
  String get homeTourSectionsTitle => 'Cinq sections principales';

  @override
  String get homeTourSectionsBody =>
      'Accueil pour le résumé, Planning pour la journée de votre enfant, Jeux pour les activités à la maison, Étapes pour la croissance, et Profil pour les informations et le PIN.';

  @override
  String get homeMoreTools => 'Plus d\'outils';

  @override
  String welcomeBackNamed(String childName) {
    return 'Nous sommes de nouveau là pour $childName.';
  }

  @override
  String get welcomeBack => 'Nous sommes de nouveau là pour vous.';

  @override
  String get homeParentTipLabel => 'Pour vous aujourd\'hui';

  @override
  String get homeLogMood => 'Noter l\'humeur du jour';

  @override
  String get homeTabHome => 'Accueil';

  @override
  String get homeTabSchedule => 'Planning';

  @override
  String get homeTabPlay => 'Jeux';

  @override
  String get homeTabMilestones => 'Étapes';

  @override
  String get homeTabProfile => 'Profil';
}
