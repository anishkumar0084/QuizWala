import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/features/quiz/data/models/category_stat_model.dart';
import 'package:nebula_quiz_ai/features/quiz/data/models/question_model.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/category_stat_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/friend_challenge_entities.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/post_submit_user_stats.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/practice_mistakes_bundle.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/quiz_history_item.dart';

abstract class QuizRemoteDataSource {
  Future<List<QuestionModel>> fetchQuestions({
    required String categoryId,
    required QuestionDifficulty difficulty,
  });

  /// [null] means user already completed today; non-empty list is the challenge set.
  Future<List<QuestionModel>?> fetchDailyChallenge();

  /// Server calendar day; does not download questions.
  Future<bool> fetchDailyChallengeStatus();

  Future<PostSubmitUserStats> submitScoreRemote({
    required String categoryId,
    required int score,
    required int correctCount,
    required int totalQuestions,
    bool isDailyChallenge,
    String? idempotencyKey,
  });

  Future<PostSubmitUserStats> submitQuizRemote({
    required String categoryId,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
    bool isDailyChallenge,
    bool practiceReview,
    bool xpBoosterUsed,
    String? idempotencyKey,
  });

  Future<int> fetchMistakesCount();

  Future<PracticeMistakesBundle> fetchPracticeMistakes({int limit = 10});

  Future<List<CategoryStatEntity>> fetchCategoryStats();

  Future<List<QuizHistoryItem>> fetchQuizHistory({int page = 1, int limit = 8});

  Future<FriendChallengeCreateResult> createFriendChallengeRemote({
    required String categoryId,
    QuestionDifficulty? difficulty,
    int? questionCount,
  });

  Future<FriendChallengeJoinResult> joinFriendChallengeRemote(String inviteCode);

  Future<FriendSubmitResult> submitFriendChallengeRemote({
    required String inviteCode,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
  });

  Future<Map<String, dynamic>> fetchAiExplanation({
    required String questionId,
    String? method,
  });
}

class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  QuizRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<List<QuestionModel>> fetchQuestions({
    required String categoryId,
    required QuestionDifficulty difficulty,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.questions,
        queryParameters: <String, dynamic>{
          'categoryId': categoryId,
          'difficulty': difficulty.name,
        },
      );
      final data = res.data;
      List<dynamic>? rawList;
      if (data is List<dynamic>) {
        rawList = data;
      } else if (data is Map<String, dynamic>) {
        rawList = data['data'] as List<dynamic>? ?? data['items'] as List<dynamic>?;
      }
      if (rawList == null || rawList.isEmpty) {
        throw ServerException('No questions available');
      }
      return rawList
          .map((dynamic e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load questions'), _codeFromDio(e));
    }
  }

  @override
  Future<List<QuestionModel>?> fetchDailyChallenge() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.dailyChallenge);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid daily challenge response');
      }
      if (data['alreadyCompleted'] == true) {
        return null;
      }
      final List<dynamic>? rawList = data['questions'] as List<dynamic>?;
      if (rawList == null || rawList.isEmpty) {
        throw ServerException('No daily challenge questions');
      }
      return rawList
          .map((dynamic e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load daily challenge'), _codeFromDio(e));
    }
  }

  @override
  Future<bool> fetchDailyChallengeStatus() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.dailyChallengeStatus);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid daily challenge status');
      }
      return data['alreadyCompleted'] == true;
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load daily status'), _codeFromDio(e));
    }
  }

  @override
  Future<PostSubmitUserStats> submitScoreRemote({
    required String categoryId,
    required int score,
    required int correctCount,
    required int totalQuestions,
    bool isDailyChallenge = false,
    String? idempotencyKey,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.submitScore,
        data: <String, dynamic>{
          'categoryId': categoryId,
          'score': score,
          'correctCount': correctCount,
          'totalQuestions': totalQuestions,
          if (isDailyChallenge) 'isDailyChallenge': true,
        },
        options: idempotencyKey != null && idempotencyKey.isNotEmpty
            ? Options(headers: <String, dynamic>{'Idempotency-Key': idempotencyKey})
            : null,
      );
      return _parsePostSubmitStats(res.data);
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to submit score'), _codeFromDio(e));
    }
  }

  @override
  Future<PostSubmitUserStats> submitQuizRemote({
    required String categoryId,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
    bool isDailyChallenge = false,
    bool practiceReview = false,
    bool xpBoosterUsed = false,
    String? idempotencyKey,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.submitQuiz,
        data: <String, dynamic>{
          'categoryId': categoryId,
          'answers': answers
              .map(
                (Map<String, String> a) => <String, dynamic>{
                  'questionId': a['questionId'],
                  'selectedOption': a['selectedOption'],
                },
              )
              .toList(),
          'timeTakenSeconds': timeTakenSeconds,
          if (isDailyChallenge) 'isDailyChallenge': true,
          if (practiceReview) 'practiceReview': true,
          if (xpBoosterUsed) 'xpBoosterUsed': true,
        },
        options: idempotencyKey != null && idempotencyKey.isNotEmpty
            ? Options(headers: <String, dynamic>{'Idempotency-Key': idempotencyKey})
            : null,
      );
      return _parsePostSubmitStats(res.data);
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to submit quiz'), _codeFromDio(e));
    }
  }

  @override
  Future<int> fetchMistakesCount() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.mistakesCount);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid mistakes count response');
      }
      return (data['count'] as num).toInt();
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load mistakes count'), _codeFromDio(e));
    }
  }

  @override
  Future<PracticeMistakesBundle> fetchPracticeMistakes({int limit = 10}) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.practiceMistakes,
        queryParameters: <String, dynamic>{'limit': limit},
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid practice mistakes response');
      }
      final String? categoryId = data['categoryId'] as String?;
      final int mistakeCount = (data['mistakeCount'] as num?)?.toInt() ?? 0;
      final List<dynamic>? rawList = data['questions'] as List<dynamic>?;
      final List<QuestionModel> questions = (rawList ?? <dynamic>[])
          .map((dynamic e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return PracticeMistakesBundle(
        categoryId: categoryId,
        mistakeCount: mistakeCount,
        questions: questions,
      );
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load practice mistakes'), _codeFromDio(e));
    }
  }

  @override
  Future<List<CategoryStatEntity>> fetchCategoryStats() async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(ApiConstants.categoryStats);
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid category stats response');
      }
      final List<dynamic>? raw = data['categories'] as List<dynamic>?;
      if (raw == null) {
        return <CategoryStatEntity>[];
      }
      return raw
          .map((dynamic e) => CategoryStatModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load category stats'), _codeFromDio(e));
    }
  }

  @override
  Future<List<QuizHistoryItem>> fetchQuizHistory({int page = 1, int limit = 8}) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        ApiConstants.quizHistory,
        queryParameters: <String, dynamic>{'page': page, 'limit': limit},
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid quiz history response');
      }
      final List<dynamic>? raw = data['items'] as List<dynamic>?;
      if (raw == null) {
        return <QuizHistoryItem>[];
      }
      return raw.map((dynamic e) => _parseHistoryItem(e as Map<String, dynamic>)).toList();
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to load quiz history'), _codeFromDio(e));
    }
  }

  static QuizHistoryItem _parseHistoryItem(Map<String, dynamic> j) {
    DateTime? at;
    final Object? raw = j['completedAt'] ?? j['completed_at'];
    if (raw is String && raw.isNotEmpty) {
      at = DateTime.tryParse(raw);
    }
    return QuizHistoryItem(
      id: j['id'] as String? ?? '',
      categoryName: j['categoryName'] as String? ?? j['category_name'] as String?,
      score: (j['score'] as num?)?.toInt() ?? 0,
      correctCount: (j['correctCount'] as num?)?.toInt() ?? (j['correct_answers'] as num?)?.toInt() ?? 0,
      totalQuestions:
          (j['totalQuestions'] as num?)?.toInt() ?? (j['total_questions'] as num?)?.toInt() ?? 0,
      isDailyChallenge: j['isDailyChallenge'] == true || j['is_daily_challenge'] == true,
      completedAt: at,
    );
  }

  @override
  Future<FriendChallengeCreateResult> createFriendChallengeRemote({
    required String categoryId,
    QuestionDifficulty? difficulty,
    int? questionCount,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.quizChallenges,
        data: <String, dynamic>{
          'categoryId': categoryId,
          if (difficulty != null) 'difficulty': difficulty.name,
          if (questionCount != null) 'questionCount': questionCount,
        },
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid friend challenge create response');
      }
      final List<dynamic>? rawList = data['questions'] as List<dynamic>?;
      if (rawList == null || rawList.isEmpty) {
        throw ServerException('No questions in challenge');
      }
      final List<QuestionModel> questions = rawList
          .map((dynamic e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return FriendChallengeCreateResult(
        inviteCode: data['inviteCode'] as String,
        challengeId: data['challengeId'] as String,
        categoryId: data['categoryId'] as String,
        questions: questions,
      );
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to create friend challenge'), _codeFromDio(e));
    }
  }

  @override
  Future<FriendChallengeJoinResult> joinFriendChallengeRemote(String inviteCode) async {
    try {
      final Response<dynamic> res = await _apiClient.get<dynamic>(
        '${ApiConstants.quizChallenges}/${inviteCode.trim()}',
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid friend challenge join response');
      }
      final List<dynamic>? rawList = data['questions'] as List<dynamic>?;
      if (rawList == null || rawList.isEmpty) {
        throw ServerException('No questions in challenge');
      }
      final List<QuestionModel> questions = rawList
          .map((dynamic e) => QuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();
      return FriendChallengeJoinResult(
        inviteCode: data['inviteCode'] as String,
        categoryId: data['categoryId'] as String,
        questions: questions,
        youAlreadySubmitted: data['youAlreadySubmitted'] == true,
      );
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to join friend challenge'), _codeFromDio(e));
    }
  }

  @override
  Future<FriendSubmitResult> submitFriendChallengeRemote({
    required String inviteCode,
    required List<Map<String, String>> answers,
    required int timeTakenSeconds,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        '${ApiConstants.quizChallenges}/${inviteCode.trim()}/submit',
        data: <String, dynamic>{
          'answers': answers
              .map(
                (Map<String, String> a) => <String, dynamic>{
                  'questionId': a['questionId'],
                  'selectedOption': a['selectedOption'],
                },
              )
              .toList(),
          'timeTakenSeconds': timeTakenSeconds,
        },
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid friend challenge submit response');
      }
      final Map<String, dynamic>? comp = data['comparison'] as Map<String, dynamic>?;
      return FriendSubmitResult(
        yourScore: (data['yourScore'] as num).toInt(),
        yourCorrect: (data['yourCorrect'] as num).toInt(),
        totalQuestions: (data['totalQuestions'] as num).toInt(),
        waitingForOpponent: data['waitingForOpponent'] == true,
        youWon: comp == null ? null : comp['youWon'] as bool?,
        tie: comp == null ? null : comp['tie'] as bool?,
        theirScore: comp == null ? null : (comp['theirScore'] as num?)?.toInt(),
      );
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to submit friend challenge'), _codeFromDio(e));
    }
  }

  @override
  Future<Map<String, dynamic>> fetchAiExplanation({
    required String questionId,
    String? method,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        '/quiz/explain/$questionId',
        data: <String, dynamic>{
          if (method != null) 'method': method,
        },
      );
      final Object? data = res.data;
      if (data is! Map<String, dynamic>) {
        throw ServerException('Invalid explain response');
      }
      return data;
    } on DioException catch (e) {
      throw ServerException(_messageFromDio(e, 'Failed to fetch AI explanation'), _codeFromDio(e));
    }
  }

  static String _messageFromDio(DioException e, String fallback) {
    final Object? data = e.response?.data;
    if (data is Map<String, dynamic>) {
      final Object? m = data['message'];
      if (m is String && m.isNotEmpty) {
        return m;
      }
    }
    return e.message ?? fallback;
  }

  static String? _codeFromDio(DioException e) {
    final Object? data = e.response?.data;
    if (data is Map<String, dynamic> && data['code'] is String) {
      return data['code'] as String;
    }
    return null;
  }

  static PostSubmitUserStats _parsePostSubmitStats(Object? data) {
    if (data is Map<String, dynamic>) {
      return PostSubmitUserStats.fromJson(data);
    }
    return const PostSubmitUserStats(newTotalScore: 0, currentStreak: 0);
  }
}
