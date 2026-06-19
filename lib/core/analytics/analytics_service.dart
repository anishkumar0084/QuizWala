import 'package:firebase_analytics/firebase_analytics.dart';

/// Firebase Analytics helpers for funnels and revenue debugging.
class AnalyticsService {
  AnalyticsService(this._analytics);

  final FirebaseAnalytics _analytics;

  Future<void> logQuizStart({required String source, String? categoryId}) {
    return _analytics.logEvent(
      name: 'quiz_start',
      parameters: <String, Object>{
        'source': source,
        if (categoryId != null && categoryId.isNotEmpty) 'category_id': categoryId,
      },
    );
  }

  Future<void> logQuizComplete({
    required int score,
    required int totalQuestions,
    required bool isDailyChallenge,
  }) {
    return _analytics.logEvent(
      name: 'quiz_complete',
      parameters: <String, Object>{
        'score': score,
        'total_questions': totalQuestions,
        'daily_challenge': isDailyChallenge ? 1 : 0,
      },
    );
  }

  Future<void> logRewardedAdCompleted({String placement = 'result_screen'}) {
    return _analytics.logEvent(
      name: 'rewarded_ad_completed',
      parameters: <String, Object>{'placement': placement},
    );
  }

  Future<void> logInterstitialShown({String placement = 'result_to_home'}) {
    return _analytics.logEvent(
      name: 'interstitial_shown',
      parameters: <String, Object>{'placement': placement},
    );
  }

  Future<void> logProfileNudgeShown() {
    return _analytics.logEvent(name: 'profile_nudge_shown');
  }

  Future<void> logProfileNudgeAction({required String action}) {
    return _analytics.logEvent(
      name: 'profile_nudge_action',
      parameters: <String, Object>{'action': action},
    );
  }

  Future<void> logExplanationViewed({required String source}) {
    return _analytics.logEvent(
      name: 'explanation_viewed',
      parameters: <String, Object>{'source': source},
    );
  }
}
