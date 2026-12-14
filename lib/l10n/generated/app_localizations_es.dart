// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get settings => 'Configuración';

  @override
  String get languageAndCountry => 'Idioma y país';

  @override
  String get countrySetsLanguage =>
      'El país define el idioma de la app según la lengua materna que habla la mayoría de la gente ahí. Puedes elegir otro idioma abajo.';

  @override
  String get appLanguage => 'Idioma';

  @override
  String get country => 'País';

  @override
  String get chooseOrSearchCountry => 'Elige o busca un país';

  @override
  String get chooseCountryForGuides =>
      'Elige un país para ver las guías que te sirven.';

  @override
  String deviceSuggestion(String countryName) {
    return 'Sugerencia del dispositivo: $countryName. Selecciónalo para confirmar.';
  }

  @override
  String get skip => 'Omitir';

  @override
  String get next => 'Siguiente';

  @override
  String get visitGroup => 'Visitar el grupo';

  @override
  String get onboardingCommunityMessage =>
      'No estás solo — hay un grupo de padres que también está pasando por esto.';

  @override
  String get onboardingSupportTitle => 'Apoyo en\ncasa';

  @override
  String get onboardingSupportBody =>
      'Para padres que quieren guiar a su hijo cada día, aunque el centro de terapia quede lejos o sea caro.';

  @override
  String get onboardingSupportOffline => 'Todo funciona sin internet';

  @override
  String get onboardingSupportExplains => 'Cada sección explica qué hacer';

  @override
  String get onboardingSupportObserve =>
      'Una forma de observar, no de diagnosticar';

  @override
  String get onboardingRoutineTitle => 'Agenda y\nemociones';

  @override
  String get onboardingRoutineBody =>
      'Muéstrale a tu hijo lo que sigue y anota cómo se siente hoy.';

  @override
  String get onboardingRoutineVisualSchedule =>
      'Una agenda visual para las rutinas diarias';

  @override
  String get onboardingRoutineCustom => 'Agrega tus propias rutinas';

  @override
  String get onboardingRoutineFeelings => '16 emociones, a un toque';

  @override
  String get onboardingSensoryTitle => 'Sentidos y\nconducta';

  @override
  String get onboardingSensoryBody =>
      'Descubre qué desencadena una crisis y qué actividades le ayudan a tu hijo.';

  @override
  String get onboardingSensoryProfile => 'Un perfil sensorial de 5 sentidos';

  @override
  String get onboardingSensoryActivities =>
      'Actividades en casa con temporizador';

  @override
  String get onboardingSensoryIncidents =>
      'Notas de incidentes con el modelo ABC';

  @override
  String get onboardingMilestonesTitle => 'Hitos y\nestrellas';

  @override
  String get onboardingMilestonesBody =>
      'Sigue cómo crece tu hijo y convierte cada logro en un premio de verdad.';

  @override
  String get onboardingMilestonesAreas => 'Hitos en 4 áreas del desarrollo';

  @override
  String get onboardingMilestonesStars =>
      'Una estrella por cada tarea terminada';

  @override
  String get onboardingMilestonesRewards => 'Tú decides los premios';

  @override
  String get onboardingReportsTitle => 'Reportes y\nprivacidad';

  @override
  String get onboardingReportsBody =>
      'Un PDF para llevar a la consulta — y datos que nunca salen de tu teléfono.';

  @override
  String get onboardingReportsComplete =>
      'Un reporte completo para el pediatra del desarrollo';

  @override
  String get onboardingReportsOffline =>
      'Sin cuenta y sin necesidad de internet';

  @override
  String get onboardingReportsProtection =>
      'Protegido con PIN o huella digital';

  @override
  String get disclaimerTitle => 'Una nota importante de salud';

  @override
  String get disclaimerHeadline => 'Esto no reemplaza un diagnóstico.';

  @override
  String get disclaimerBody =>
      'La app AuDHD es una guía de apoyo en casa y NO reemplaza un diagnóstico formal de un pediatra del desarrollo. Un niño puede mostrar señales como estas sin tener esa condición — o sin tener ninguna condición. Consulta a un profesional para una evaluación adecuada.';

  @override
  String get disclaimerScope =>
      'Esto es para cualquier mamá o papá que cría a un niño con necesidades especiales — autismo, TDAH, retraso del habla, o todavía sin respuesta.';

  @override
  String get disclaimerAcknowledge => 'Entiendo';

  @override
  String get homeTourStarsTitle => 'Las estrellas de Kiko';

  @override
  String get homeTourStarsBody =>
      'Esto sube con cada actividad terminada y cada hito logrado. Tócalo para ver los premios que pusiste para tu hijo.';

  @override
  String get homeTourQuickLinksTitle => 'Tres botones rápidos';

  @override
  String get homeTourQuickLinksBody =>
      'Novedades muestra lo que se agregó a la app. Grupo abre el Facebook de padres. Calificar abre la Play Store.';

  @override
  String get homeTourSectionsTitle => 'Cinco secciones principales';

  @override
  String get homeTourSectionsBody =>
      'Inicio para el resumen, Agenda para el día de tu hijo, Jugar para cosas que hacer en casa, Hitos para el crecimiento y Perfil para los datos y el PIN.';

  @override
  String get homeMoreTools => 'Más herramientas';

  @override
  String welcomeBackNamed(String childName) {
    return 'Aquí estamos otra vez por $childName.';
  }

  @override
  String get welcomeBack => 'Aquí estamos otra vez por ti.';

  @override
  String get homeParentTipLabel => 'Para ti hoy';

  @override
  String get homeLogMood => 'Anotar el ánimo de hoy';

  @override
  String get homeTabHome => 'Inicio';

  @override
  String get homeTabSchedule => 'Agenda';

  @override
  String get homeTabPlay => 'Jugar';

  @override
  String get homeTabMilestones => 'Hitos';

  @override
  String get homeTabProfile => 'Perfil';
}
