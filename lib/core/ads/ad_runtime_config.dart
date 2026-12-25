import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:nebula_quiz_ai/core/constants/ad_constants.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/payments/payment_models.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nebula_quiz_ai/core/config/study_goal.dart';

/// Remote app control from `GET /v1/config/mobile` (admin panel → PostgreSQL).
/// Cached locally; refreshed on cold start, app resume, and home pull-to-refresh.
class AdRuntimeConfig extends ChangeNotifier {
  AdRuntimeConfig(this._prefs);

  final SharedPreferences _prefs;

  static const List<StudyGoal> _fallbackGoals = <StudyGoal>[
    StudyGoal(slug: 'neet', name: 'NEET (UG)', nameHindi: 'नीट', sortOrder: 10),
    StudyGoal(slug: 'jee', name: 'JEE (Main & Advanced)', nameHindi: 'जेईई', sortOrder: 20),
    StudyGoal(slug: 'ssc', name: 'SSC / Government exams', nameHindi: 'एसएससी', sortOrder: 30),
    StudyGoal(slug: 'upsc', name: 'UPSC / Civil Services', nameHindi: 'यूपीएससी', sortOrder: 40),
    StudyGoal(slug: 'placement', name: 'Campus placement & aptitude', nameHindi: 'प्लेसमेंट', sortOrder: 50),
    StudyGoal(slug: 'general', name: 'General knowledge', nameHindi: 'सामान्य ज्ञान', sortOrder: 60),
  ];

  List<StudyGoal> _studyGoals = <StudyGoal>[];
  List<StudyGoal> get studyGoals => _studyGoals.isNotEmpty ? _studyGoals : _fallbackGoals;

  bool _adsEnabled = true;
  bool _bannerAdsEnabled = true;
  bool _interstitialAdsEnabled = true;
  bool _rewardedAdsEnabled = true;
  bool _premiumSubscriptionEnabled = false;
  bool _globalSearchEnabled = false;
  bool _battleEnabled = true;
  bool _friendChallengesEnabled = true;
  bool _questsEnabled = true;
  bool _shopEnabled = true;
  bool _maintenanceMode = false;
  bool _announcementEnabled = false;

  String _maintenanceMessage = '';
  String _minAppVersionAndroid = '';
  String _minAppVersionIos = '';
  String _forceUpdateUrl = '';
  String _announcementTitle = '';
  String _announcementBody = '';
  String _announcementRoute = '';
  String _defaultFcmTopic = 'nebulaquiz_general';
  bool _telegramEnabled = true;
  String _telegramUrl = ApiConstants.telegramChannelUrl;
  String _telegramTitle = '';
  String _telegramSubtitle = '';
  String _shareAppUrl = 'https://apncodix.com/site/nebulaquiz-ai';
  int _dailyFreeQuestionsLimit = 40;
  int _dailyFreeBattlesLimit = 5;
  int _adFreeGraceDays = 2;
  String? _updatedAt;

  int _interstitialEveryNQuizzes = 3;
  int _dailyRewardGems = 5;
  int _rewardedAdGems = 3;
  int _rewardedAdMaxPerDay = 8;
  int _livesMax = 5;
  int _lifeRefillMinutes = 30;
  int _anonymousQuizLimit = 3;
  MobilePaymentsConfig _payments = const MobilePaymentsConfig();

  bool get adsEnabled => _adsEnabled;
  MobilePaymentsConfig get payments => _payments;
  bool get bannerAdsEnabled => _adsEnabled && _bannerAdsEnabled;
  bool get interstitialAdsEnabled => _adsEnabled && _interstitialAdsEnabled;
  bool get rewardedAdsEnabled => _adsEnabled && _rewardedAdsEnabled;

  bool get premiumSubscriptionEnabled => _premiumSubscriptionEnabled;
  bool get globalSearchEnabled => _globalSearchEnabled;
  bool get battleEnabled => _battleEnabled;
  bool get friendChallengesEnabled => _friendChallengesEnabled;
  bool get questsEnabled => _questsEnabled;
  bool get shopEnabled => _shopEnabled;

  bool get maintenanceMode => _maintenanceMode;
  String get maintenanceMessage => _maintenanceMessage;
  String get minAppVersionAndroid => _minAppVersionAndroid;
  String get minAppVersionIos => _minAppVersionIos;
  String get forceUpdateUrl => _forceUpdateUrl;

  bool get announcementEnabled => _announcementEnabled;
  String get announcementTitle => _announcementTitle;
  String get announcementBody => _announcementBody;
  String get announcementRoute => _announcementRoute;
  String get defaultFcmTopic => _defaultFcmTopic;
  bool get telegramEnabled => _telegramEnabled;
  String get telegramUrl => _telegramUrl.trim().isNotEmpty ? _telegramUrl.trim() : ApiConstants.telegramChannelUrl;
  String get telegramTitle => _telegramTitle;
  String get telegramSubtitle => _telegramSubtitle;
  String get shareAppUrl => _shareAppUrl.trim().isNotEmpty ? _shareAppUrl.trim() : 'https://apncodix.com/site/nebulaquiz-ai';
  int get dailyFreeQuestionsLimit => _dailyFreeQuestionsLimit;
  int get dailyFreeBattlesLimit => _dailyFreeBattlesLimit;
  int get adFreeGraceDays => _adFreeGraceDays;
  String? get updatedAt => _updatedAt;

  int get interstitialEveryNQuizzes => _interstitialEveryNQuizzes.clamp(1, 20);
  int get dailyRewardGems => _dailyRewardGems;
  int get rewardedAdGems => _rewardedAdGems;
  int get rewardedAdMaxPerDay => _rewardedAdMaxPerDay;
  int get livesMax => _livesMax;
  int get lifeRefillMinutes => _lifeRefillMinutes;
  int get anonymousQuizLimit => _anonymousQuizLimit;

  String get bannerUnitId => _effectiveId(StorageKeys.remoteBannerId, AdConstants.bannerUnitId);
  String get rewardedUnitId => _effectiveId(StorageKeys.remoteRewardedId, AdConstants.rewardedUnitId);
  String get interstitialUnitId =>
      _effectiveId(StorageKeys.remoteInterstitialId, AdConstants.interstitialUnitId);

  String _effectiveId(String prefKey, String compileTime) {
    final String? remote = _prefs.getString(prefKey);
    if (remote != null && remote.isNotEmpty) {
      return remote;
    }
    return compileTime;
  }

  void loadFromPrefs() {
    final String? raw = _prefs.getString(StorageKeys.remoteMobileConfigJson);
    if (raw != null && raw.isNotEmpty) {
      try {
        _applyJson(jsonDecode(raw) as Map<String, dynamic>);
      } on Object {
        _loadLegacyPrefs();
      }
    } else {
      _loadLegacyPrefs();
    }

    final String? rawGoals = _prefs.getString(StorageKeys.remoteStudyGoalsJson);
    if (rawGoals != null && rawGoals.isNotEmpty) {
      try {
        final List<dynamic> decoded = jsonDecode(rawGoals) as List<dynamic>;
        _studyGoals = decoded
            .map((dynamic item) => StudyGoal.fromJson(item as Map<String, dynamic>))
            .toList();
      } on Object {
        _studyGoals = <StudyGoal>[];
      }
    } else {
      _studyGoals = <StudyGoal>[];
    }
    notifyListeners();
  }

  void _loadLegacyPrefs() {
    _adsEnabled = _prefs.getBool(StorageKeys.remoteAdsEnabled) ?? true;
  }

  Future<void> refreshFromApi(ApiClient api) async {
    bool updated = false;
    try {
      final response = await api.get<dynamic>(ApiConstants.mobilePublicConfig);
      final Object? data = response.data;
      if (data is Map<String, dynamic>) {
        await _persistResponse(data);
        _applyJson(data);
        updated = true;
      }
    } on Object {
      // Offline — keep cached prefs
    }

    try {
      final response = await api.get<dynamic>(ApiConstants.studyGoals);
      final Object? body = response.data;
      if (body is Map<String, dynamic> && body['success'] == true) {
        final Object? data = body['data'];
        if (data is List<dynamic>) {
          await _prefs.setString(StorageKeys.remoteStudyGoalsJson, jsonEncode(data));
          _studyGoals = data
              .map((dynamic item) => StudyGoal.fromJson(item as Map<String, dynamic>))
              .toList();
          updated = true;
        }
      }
    } on Object {
      // Offline — keep cached prefs
    }

    if (updated) {
      notifyListeners();
    }
  }

  Future<void> _persistResponse(Map<String, dynamic> json) async {
    await _prefs.setString(StorageKeys.remoteMobileConfigJson, jsonEncode(json));
    final Object? ads = json['adsEnabled'];
    if (ads is bool) {
      await _prefs.setBool(StorageKeys.remoteAdsEnabled, ads);
    }
    await _applyId(StorageKeys.remoteBannerId, json['bannerUnitId']);
    await _applyId(StorageKeys.remoteRewardedId, json['rewardedUnitId']);
    await _applyId(StorageKeys.remoteInterstitialId, json['interstitialUnitId']);
  }

  void _applyJson(Map<String, dynamic> json) {
    _adsEnabled = json['adsEnabled'] as bool? ?? _adsEnabled;
    _bannerAdsEnabled = json['bannerAdsEnabled'] as bool? ?? true;
    _interstitialAdsEnabled = json['interstitialAdsEnabled'] as bool? ?? true;
    _rewardedAdsEnabled = json['rewardedAdsEnabled'] as bool? ?? true;
    _premiumSubscriptionEnabled = json['premiumSubscriptionEnabled'] as bool? ?? false;
    _globalSearchEnabled = json['globalSearchEnabled'] as bool? ?? false;
    _battleEnabled = json['battleEnabled'] as bool? ?? true;
    _friendChallengesEnabled = json['friendChallengesEnabled'] as bool? ?? true;
    _questsEnabled = json['questsEnabled'] as bool? ?? true;
    _shopEnabled = json['shopEnabled'] as bool? ?? true;
    _maintenanceMode = json['maintenanceMode'] as bool? ?? false;
    _maintenanceMessage = json['maintenanceMessage'] as String? ?? '';
    _minAppVersionAndroid = json['minAppVersionAndroid'] as String? ?? '';
    _minAppVersionIos = json['minAppVersionIos'] as String? ?? '';
    _forceUpdateUrl = json['forceUpdateUrl'] as String? ?? '';
    _announcementEnabled = json['announcementEnabled'] as bool? ?? false;
    _announcementTitle = json['announcementTitle'] as String? ?? '';
    _announcementBody = json['announcementBody'] as String? ?? '';
    _announcementRoute = json['announcementRoute'] as String? ?? '';
    _defaultFcmTopic = json['defaultFcmTopic'] as String? ?? 'nebulaquiz_general';
    _telegramEnabled = json['telegramEnabled'] as bool? ?? true;
    _telegramUrl = json['telegramUrl'] as String? ?? ApiConstants.telegramChannelUrl;
    _telegramTitle = json['telegramTitle'] as String? ?? '';
    _telegramSubtitle = json['telegramSubtitle'] as String? ?? '';
    _shareAppUrl = json['shareAppUrl'] as String? ?? 'https://apncodix.com/site/nebulaquiz-ai';
    _dailyFreeQuestionsLimit = (json['dailyFreeQuestionsLimit'] as num?)?.toInt() ?? 40;
    _dailyFreeBattlesLimit = (json['dailyFreeBattlesLimit'] as num?)?.toInt() ?? 5;
    _adFreeGraceDays = (json['adFreeGraceDays'] as num?)?.toInt() ?? 2;
    _updatedAt = json['updatedAt'] as String?;
    _interstitialEveryNQuizzes = (json['interstitialEveryNQuizzes'] as num?)?.toInt() ?? 3;
    _dailyRewardGems = (json['dailyRewardGems'] as num?)?.toInt() ?? 5;
    _rewardedAdGems = (json['rewardedAdGems'] as num?)?.toInt() ?? 3;
    _rewardedAdMaxPerDay = (json['rewardedAdMaxPerDay'] as num?)?.toInt() ?? 8;
    _livesMax = (json['livesMax'] as num?)?.toInt() ?? 5;
    _lifeRefillMinutes = (json['lifeRefillMinutes'] as num?)?.toInt() ?? 30;
    _anonymousQuizLimit = (json['anonymousQuizLimit'] as num?)?.toInt() ?? 3;
    _payments = MobilePaymentsConfig.fromJson(
      json['payments'] as Map<String, dynamic>?,
    );
  }

  Future<void> _applyId(String prefKey, Object? value) async {
    if (value is! String) {
      return;
    }
    final String v = value.trim();
    if (v.isEmpty) {
      await _prefs.remove(prefKey);
    } else {
      await _prefs.setString(prefKey, v);
    }
  }
}
