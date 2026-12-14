// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get settings => 'Настройки';

  @override
  String get languageAndCountry => 'Язык и страна';

  @override
  String get countrySetsLanguage =>
      'Страна задаёт язык приложения — родной язык большинства людей там. Ниже можно выбрать другой язык.';

  @override
  String get appLanguage => 'Язык';

  @override
  String get country => 'Страна';

  @override
  String get chooseOrSearchCountry => 'Выберите или найдите страну';

  @override
  String get chooseCountryForGuides =>
      'Выберите страну, чтобы видеть подходящие для вас гиды.';

  @override
  String deviceSuggestion(String countryName) {
    return 'Предложение устройства: $countryName. Нажмите, чтобы подтвердить.';
  }

  @override
  String get skip => 'Пропустить';

  @override
  String get next => 'Далее';

  @override
  String get visitGroup => 'Перейти в группу';

  @override
  String get onboardingCommunityMessage =>
      'Вы не одни — есть группа родителей, которые проходят через то же самое.';

  @override
  String get onboardingSupportTitle => 'Поддержка\nдома';

  @override
  String get onboardingSupportBody =>
      'Для родителей, которые хотят каждый день помогать ребёнку, даже когда центр терапии далеко или дорого стоит.';

  @override
  String get onboardingSupportOffline => 'Всё работает без интернета';

  @override
  String get onboardingSupportExplains =>
      'В каждом разделе объясняется, что делать';

  @override
  String get onboardingSupportObserve =>
      'Способ наблюдать, а не ставить диагноз';

  @override
  String get onboardingRoutineTitle => 'Расписание\nи чувства';

  @override
  String get onboardingRoutineBody =>
      'Покажите ребёнку, что будет дальше, и отмечайте, как он себя чувствует сегодня.';

  @override
  String get onboardingRoutineVisualSchedule =>
      'Визуальное расписание для распорядка дня';

  @override
  String get onboardingRoutineCustom => 'Добавляйте свои дела в распорядок';

  @override
  String get onboardingRoutineFeelings => '16 чувств — в одно касание';

  @override
  String get onboardingSensoryTitle => 'Сенсорика\nи поведение';

  @override
  String get onboardingSensoryBody =>
      'Узнайте, что вызывает срыв и какие занятия помогают ребёнку.';

  @override
  String get onboardingSensoryProfile => 'Сенсорный профиль по 5 чувствам';

  @override
  String get onboardingSensoryActivities => 'Занятия дома с таймером';

  @override
  String get onboardingSensoryIncidents => 'Записи о случаях по модели ABC';

  @override
  String get onboardingMilestonesTitle => 'Этапы развития\nи звёздочки';

  @override
  String get onboardingMilestonesBody =>
      'Следите за тем, как растёт ребёнок, и превращайте каждую победу в настоящую награду.';

  @override
  String get onboardingMilestonesAreas => 'Этапы развития в 4 областях';

  @override
  String get onboardingMilestonesStars =>
      'Звёздочка за каждое выполненное дело';

  @override
  String get onboardingMilestonesRewards => 'Награды выбираете вы';

  @override
  String get onboardingReportsTitle => 'Отчёты\nи приватность';

  @override
  String get onboardingReportsBody =>
      'Один PDF, который можно взять на консультацию, — и данные, которые никогда не покидают ваш телефон.';

  @override
  String get onboardingReportsComplete =>
      'Полный отчёт для педиатра по развитию';

  @override
  String get onboardingReportsOffline => 'Не нужны ни аккаунт, ни интернет';

  @override
  String get onboardingReportsProtection =>
      'Защита PIN-кодом или отпечатком пальца';

  @override
  String get disclaimerTitle => 'Важное замечание о здоровье';

  @override
  String get disclaimerHeadline => 'Это не замена диагнозу.';

  @override
  String get disclaimerBody =>
      'Приложение AuDHD — это помощник для поддержки дома, и оно НЕ заменяет официальный диагноз, который ставит педиатр по развитию. У ребёнка могут быть такие признаки без этого состояния — или вообще без какого-либо состояния. Пожалуйста, обратитесь к специалисту для полноценного обследования.';

  @override
  String get disclaimerScope =>
      'Это для любого родителя, который растит ребёнка с особыми потребностями, — аутизм, СДВГ, задержка речи или ответа пока нет.';

  @override
  String get disclaimerAcknowledge => 'Понятно';

  @override
  String get homeTourStarsTitle => 'Звёздочки Kiko';

  @override
  String get homeTourStarsBody =>
      'Их становится больше за каждое законченное занятие и достигнутый этап развития. Нажмите, чтобы увидеть награды, которые вы назначили ребёнку.';

  @override
  String get homeTourQuickLinksTitle => 'Три быстрые кнопки';

  @override
  String get homeTourQuickLinksBody =>
      '«Новое» показывает, что появилось в приложении. «Группа» открывает Facebook родителей. «Оценить» открывает Play Store.';

  @override
  String get homeTourSectionsTitle => 'Пять главных разделов';

  @override
  String get homeTourSectionsBody =>
      '«Главная» — сводка, «Расписание» — день ребёнка, «Игры» — занятия дома, «Этапы» — развитие, «Профиль» — данные и PIN.';

  @override
  String get homeMoreTools => 'Другие инструменты';

  @override
  String welcomeBackNamed(String childName) {
    return 'Снова вместе: вы и $childName.';
  }

  @override
  String get welcomeBack => 'Мы снова здесь ради вас.';

  @override
  String get homeParentTipLabel => 'Для вас сегодня';

  @override
  String get homeLogMood => 'Отметить настроение';

  @override
  String get homeTabHome => 'Главная';

  @override
  String get homeTabSchedule => 'Расписание';

  @override
  String get homeTabPlay => 'Игры';

  @override
  String get homeTabMilestones => 'Этапы';

  @override
  String get homeTabProfile => 'Профиль';
}
