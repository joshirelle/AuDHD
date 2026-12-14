// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get settings => '設定';

  @override
  String get languageAndCountry => '言語と国';

  @override
  String get countrySetsLanguage =>
      '国を選ぶと、その国で多くの人が話している母語がアプリの言語になります。下で別の言語を選ぶこともできます。';

  @override
  String get appLanguage => '言語';

  @override
  String get country => '国';

  @override
  String get chooseOrSearchCountry => '国を選ぶか検索';

  @override
  String get chooseCountryForGuides => '国を選ぶと、あなたに合ったガイドが表示されます。';

  @override
  String deviceSuggestion(String countryName) {
    return '端末からの候補：$countryName。選んで確定してください。';
  }

  @override
  String get skip => 'スキップ';

  @override
  String get next => '次へ';

  @override
  String get visitGroup => 'グループを見る';

  @override
  String get onboardingCommunityMessage =>
      'あなたはひとりではありません。同じ道を歩んでいる保護者のグループがあります。';

  @override
  String get onboardingSupportTitle => 'おうちで\nサポート';

  @override
  String get onboardingSupportBody =>
      '療育施設が遠かったり費用が高かったりしても、毎日お子さんを支えたい保護者のために。';

  @override
  String get onboardingSupportOffline => 'すべてインターネットなしで使えます';

  @override
  String get onboardingSupportExplains => 'どのセクションにも、何をすればいいかの説明があります';

  @override
  String get onboardingSupportObserve => '観察するためのもので、診断するためのものではありません';

  @override
  String get onboardingRoutineTitle => 'スケジュールと\n気持ち';

  @override
  String get onboardingRoutineBody => '次に何があるかをお子さんに見せて、今日の気持ちを記録しましょう。';

  @override
  String get onboardingRoutineVisualSchedule => '毎日のルーティンのための、目で見るスケジュール';

  @override
  String get onboardingRoutineCustom => '自分でルーティンを追加できます';

  @override
  String get onboardingRoutineFeelings => '16の気持ちを、ワンタップで';

  @override
  String get onboardingSensoryTitle => '感覚と\n行動';

  @override
  String get onboardingSensoryBody =>
      '何がパニックのきっかけになるのか、どんな活動がお子さんの助けになるのかを見つけましょう。';

  @override
  String get onboardingSensoryProfile => '5つの感覚にわたる感覚のプロフィール';

  @override
  String get onboardingSensoryActivities => 'タイマーつきのおうちでできる活動';

  @override
  String get onboardingSensoryIncidents => 'ABCモデルを使った出来事の記録';

  @override
  String get onboardingMilestonesTitle => '発達の目安と\nスター';

  @override
  String get onboardingMilestonesBody => 'お子さんの成長を記録して、できたことを実際のごほうびに変えましょう。';

  @override
  String get onboardingMilestonesAreas => '4つの発達分野にわたる発達の目安';

  @override
  String get onboardingMilestonesStars => 'タスクをひとつ終えるごとにスター1個';

  @override
  String get onboardingMilestonesRewards => 'ごほうびはあなたが決めます';

  @override
  String get onboardingReportsTitle => 'レポートと\nプライバシー';

  @override
  String get onboardingReportsBody => '受診に持っていけるPDFがひとつ。データはスマートフォンの外に出ません。';

  @override
  String get onboardingReportsComplete => '発達専門の小児科医に見せられる、まとまったレポート';

  @override
  String get onboardingReportsOffline => 'アカウントもインターネットも不要';

  @override
  String get onboardingReportsProtection => 'PINまたは指紋で保護';

  @override
  String get disclaimerTitle => '健康に関する大切なお知らせ';

  @override
  String get disclaimerHeadline => 'これは診断の代わりにはなりません。';

  @override
  String get disclaimerBody =>
      'AuDHDアプリは、おうちでのサポートのためのガイドであり、発達専門の小児科医による正式な診断の代わりにはなりません。こうしたサインが見られても、その状態があるとは限りません。何の状態もないこともあります。きちんとした評価のために、専門家にご相談ください。';

  @override
  String get disclaimerScope =>
      '特別な支援が必要なお子さんを育てている、すべての保護者のためのアプリです。自閉スペクトラム症、ADHD、ことばの遅れ、まだ答えが出ていない場合も含みます。';

  @override
  String get disclaimerAcknowledge => 'わかりました';

  @override
  String get homeTourStarsTitle => 'Kikoのスター';

  @override
  String get homeTourStarsBody =>
      '活動を終えたり、発達の目安を達成したりするたびに増えます。タップすると、お子さんのために決めたごほうびが見られます。';

  @override
  String get homeTourQuickLinksTitle => '3つのクイックボタン';

  @override
  String get homeTourQuickLinksBody =>
      '「新着」はアプリに追加されたものを表示します。「グループ」は保護者のFacebookを開きます。「評価する」はPlayストアを開きます。';

  @override
  String get homeTourSectionsTitle => '5つのメインセクション';

  @override
  String get homeTourSectionsBody =>
      '「ホーム」はまとめ、「スケジュール」はお子さんの1日、「あそび」はおうちでできること、「発達の目安」は成長、「プロフィール」は詳細とPINです。';

  @override
  String get homeMoreTools => 'そのほかのツール';

  @override
  String welcomeBackNamed(String childName) {
    return '今日も$childNameのために、ここにいます。';
  }

  @override
  String get welcomeBack => '今日もあなたのために、ここにいます。';

  @override
  String get homeParentTipLabel => '今日のあなたへ';

  @override
  String get homeLogMood => '今日の気分を記録';

  @override
  String get homeTabHome => 'ホーム';

  @override
  String get homeTabSchedule => 'スケジュール';

  @override
  String get homeTabPlay => 'あそび';

  @override
  String get homeTabMilestones => '発達の目安';

  @override
  String get homeTabProfile => 'プロフィール';
}
