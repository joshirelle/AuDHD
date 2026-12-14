// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get settings => 'Configurações';

  @override
  String get languageAndCountry => 'Idioma e país';

  @override
  String get countrySetsLanguage =>
      'O país define o idioma do app conforme a língua materna que a maioria das pessoas fala lá. Você pode escolher outro idioma abaixo.';

  @override
  String get appLanguage => 'Idioma';

  @override
  String get country => 'País';

  @override
  String get chooseOrSearchCountry => 'Escolha ou pesquise um país';

  @override
  String get chooseCountryForGuides =>
      'Escolha um país para ver os guias que servem para você.';

  @override
  String deviceSuggestion(String countryName) {
    return 'Sugestão do aparelho: $countryName. Toque para confirmar.';
  }

  @override
  String get skip => 'Pular';

  @override
  String get next => 'Próximo';

  @override
  String get visitGroup => 'Visitar o grupo';

  @override
  String get onboardingCommunityMessage =>
      'Você não está sozinho — há um grupo de pais passando por isso também.';

  @override
  String get onboardingSupportTitle => 'Apoio em\ncasa';

  @override
  String get onboardingSupportBody =>
      'Para pais que querem orientar o filho todos os dias, mesmo quando o centro de terapia fica longe ou é caro.';

  @override
  String get onboardingSupportOffline => 'Tudo funciona sem internet';

  @override
  String get onboardingSupportExplains => 'Cada seção explica o que fazer';

  @override
  String get onboardingSupportObserve =>
      'Um jeito de observar, não de diagnosticar';

  @override
  String get onboardingRoutineTitle => 'Agenda e\nsentimentos';

  @override
  String get onboardingRoutineBody =>
      'Mostre ao seu filho o que vem depois e registre como ele se sente hoje.';

  @override
  String get onboardingRoutineVisualSchedule =>
      'Uma agenda visual para as rotinas do dia';

  @override
  String get onboardingRoutineCustom => 'Adicione suas próprias rotinas';

  @override
  String get onboardingRoutineFeelings => '16 sentimentos, a um toque';

  @override
  String get onboardingSensoryTitle => 'Sensorial e\ncomportamento';

  @override
  String get onboardingSensoryBody =>
      'Descubra o que desencadeia uma crise e quais atividades ajudam seu filho.';

  @override
  String get onboardingSensoryProfile => 'Um perfil sensorial dos 5 sentidos';

  @override
  String get onboardingSensoryActivities => 'Atividades em casa com cronômetro';

  @override
  String get onboardingSensoryIncidents =>
      'Registro de incidentes com o modelo ABC';

  @override
  String get onboardingMilestonesTitle => 'Marcos e\nestrelas';

  @override
  String get onboardingMilestonesBody =>
      'Acompanhe como seu filho cresce e transforme cada conquista numa recompensa na vida real.';

  @override
  String get onboardingMilestonesAreas =>
      'Marcos do desenvolvimento em 4 áreas';

  @override
  String get onboardingMilestonesStars =>
      'Uma estrela para cada tarefa concluída';

  @override
  String get onboardingMilestonesRewards => 'Você decide as recompensas';

  @override
  String get onboardingReportsTitle => 'Relatórios e\nprivacidade';

  @override
  String get onboardingReportsBody =>
      'Um PDF para levar à consulta — e dados que nunca saem do seu celular.';

  @override
  String get onboardingReportsComplete =>
      'Um relatório completo para o pediatra do desenvolvimento';

  @override
  String get onboardingReportsOffline => 'Sem conta e sem precisar de internet';

  @override
  String get onboardingReportsProtection =>
      'Protegido por PIN ou impressão digital';

  @override
  String get disclaimerTitle => 'Um aviso importante sobre saúde';

  @override
  String get disclaimerHeadline => 'Isto não substitui um diagnóstico.';

  @override
  String get disclaimerBody =>
      'O app AuDHD é um guia para o apoio em casa e NÃO substitui um diagnóstico formal feito por um pediatra do desenvolvimento. Uma criança pode mostrar sinais como estes sem ter essa condição — ou sem ter condição nenhuma. Consulte um profissional para uma avaliação adequada.';

  @override
  String get disclaimerScope =>
      'É para qualquer mãe ou pai que cria uma criança com necessidades especiais — autismo, TDAH, atraso na fala ou ainda sem resposta.';

  @override
  String get disclaimerAcknowledge => 'Entendi';

  @override
  String get homeTourStarsTitle => 'As estrelas do Kiko';

  @override
  String get homeTourStarsBody =>
      'Este número sobe a cada atividade concluída e a cada marco alcançado. Toque para ver as recompensas que você definiu para seu filho.';

  @override
  String get homeTourQuickLinksTitle => 'Três botões rápidos';

  @override
  String get homeTourQuickLinksBody =>
      'Novidades mostra o que foi adicionado ao app. Grupo abre o Facebook dos pais. Avaliar abre a Play Store.';

  @override
  String get homeTourSectionsTitle => 'Cinco seções principais';

  @override
  String get homeTourSectionsBody =>
      'Início para o resumo, Agenda para o dia do seu filho, Brincar para coisas para fazer em casa, Marcos para o crescimento e Perfil para os dados e o PIN.';

  @override
  String get homeMoreTools => 'Mais ferramentas';

  @override
  String welcomeBackNamed(String childName) {
    return 'Estamos aqui de novo por $childName.';
  }

  @override
  String get welcomeBack => 'Estamos aqui de novo por você.';

  @override
  String get homeParentTipLabel => 'Para você hoje';

  @override
  String get homeLogMood => 'Registrar o humor de hoje';

  @override
  String get homeTabHome => 'Início';

  @override
  String get homeTabSchedule => 'Agenda';

  @override
  String get homeTabPlay => 'Brincar';

  @override
  String get homeTabMilestones => 'Marcos';

  @override
  String get homeTabProfile => 'Perfil';
}
