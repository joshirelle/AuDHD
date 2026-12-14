// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get settings => '设置';

  @override
  String get languageAndCountry => '语言和国家/地区';

  @override
  String get countrySetsLanguage => '所选国家/地区会把应用语言设为当地大多数人使用的母语。您也可以在下方选择其他语言。';

  @override
  String get appLanguage => '语言';

  @override
  String get country => '国家/地区';

  @override
  String get chooseOrSearchCountry => '选择或搜索国家/地区';

  @override
  String get chooseCountryForGuides => '选择国家/地区，以显示与您相关的指南。';

  @override
  String deviceSuggestion(String countryName) {
    return '设备建议：$countryName。请选择以确认。';
  }

  @override
  String get skip => '跳过';

  @override
  String get next => '下一步';

  @override
  String get visitGroup => '访问社群';

  @override
  String get onboardingCommunityMessage => '您并不孤单——有一群家长也在经历同样的事。';

  @override
  String get onboardingSupportTitle => '在家\n支持孩子';

  @override
  String get onboardingSupportBody => '为想要每天引导孩子的家长而设，即使治疗中心离得远或费用高。';

  @override
  String get onboardingSupportOffline => '所有功能无需联网即可使用';

  @override
  String get onboardingSupportExplains => '每个部分都会说明该怎么做';

  @override
  String get onboardingSupportObserve => '用于观察，而不是用于诊断';

  @override
  String get onboardingRoutineTitle => '日程与\n感受';

  @override
  String get onboardingRoutineBody => '让孩子看到接下来要做什么，并记录孩子今天的感受。';

  @override
  String get onboardingRoutineVisualSchedule => '日常流程的视觉日程表';

  @override
  String get onboardingRoutineCustom => '添加您自己的日常流程';

  @override
  String get onboardingRoutineFeelings => '16种感受，一点即可记录';

  @override
  String get onboardingSensoryTitle => '感官与\n行为';

  @override
  String get onboardingSensoryBody => '找出引发情绪崩溃的原因，以及哪些活动对孩子有帮助。';

  @override
  String get onboardingSensoryProfile => '涵盖5种感官的感官档案';

  @override
  String get onboardingSensoryActivities => '带计时器的家庭活动';

  @override
  String get onboardingSensoryIncidents => '用ABC模型记录事件';

  @override
  String get onboardingMilestonesTitle => '里程碑\n与星星';

  @override
  String get onboardingMilestonesBody => '记录孩子的成长，把每一次进步变成现实生活中的奖励。';

  @override
  String get onboardingMilestonesAreas => '涵盖4个发育领域的里程碑';

  @override
  String get onboardingMilestonesStars => '每完成一项任务，就得到一颗星星';

  @override
  String get onboardingMilestonesRewards => '奖励由您决定';

  @override
  String get onboardingReportsTitle => '报告与\n隐私';

  @override
  String get onboardingReportsBody => '一份可以带去就诊的PDF——数据始终不会离开您的手机。';

  @override
  String get onboardingReportsComplete => '一份给发育行为儿科医生的完整报告';

  @override
  String get onboardingReportsOffline => '无需账号，无需联网';

  @override
  String get onboardingReportsProtection => '用PIN码或指纹保护';

  @override
  String get disclaimerTitle => '重要健康提示';

  @override
  String get disclaimerHeadline => '本应用不能代替诊断。';

  @override
  String get disclaimerBody =>
      'AuDHD应用是在家支持孩子的指南，不能代替发育行为儿科医生的正式诊断。孩子可能表现出类似的迹象，但并没有那种情况——或者根本没有任何情况。请咨询专业人士进行正规评估。';

  @override
  String get disclaimerScope => '本应用适合所有养育有特殊需要孩子的家长——自闭症、ADHD、语言发育迟缓，或者还没有答案。';

  @override
  String get disclaimerAcknowledge => '我明白了';

  @override
  String get homeTourStarsTitle => 'Kiko的星星';

  @override
  String get homeTourStarsBody =>
      '每完成一个活动、达成一个里程碑，这里的数字就会增加。点击它，可以查看您为孩子设定的奖励。';

  @override
  String get homeTourQuickLinksTitle => '三个快捷按钮';

  @override
  String get homeTourQuickLinksBody =>
      '“新功能”显示应用新增的内容。“社群”打开家长的Facebook群组。“评分”打开Play商店。';

  @override
  String get homeTourSectionsTitle => '五个主要板块';

  @override
  String get homeTourSectionsBody =>
      '“首页”查看总结，“日程”安排孩子的一天，“玩”提供在家可做的活动，“里程碑”记录成长，“档案”填写资料和设置PIN码。';

  @override
  String get homeMoreTools => '更多工具';

  @override
  String welcomeBackNamed(String childName) {
    return '我们又一起来陪伴$childName了。';
  }

  @override
  String get welcomeBack => '我们又一起来陪伴您了。';

  @override
  String get homeParentTipLabel => '今天写给您';

  @override
  String get homeLogMood => '记录今天的心情';

  @override
  String get homeTabHome => '首页';

  @override
  String get homeTabSchedule => '日程';

  @override
  String get homeTabPlay => '玩';

  @override
  String get homeTabMilestones => '里程碑';

  @override
  String get homeTabProfile => '档案';
}
