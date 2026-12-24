import 'dart:async';
import 'dart:convert';
import 'dart:math' show Random;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/core/analytics/analytics_service.dart';
import 'package:nebula_quiz_ai/core/constants/app_constants.dart';
import 'package:nebula_quiz_ai/core/constants/shop_constants.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/utils/idempotency_key.dart';
import 'package:nebula_quiz_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nebula_quiz_ai/features/profile/domain/repositories/profile_repository.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/daily_challenge_outcome.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/repositories/quiz_repository.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_daily_challenge_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/get_questions_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/usecases/submit_score_usecase.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/state/quiz_state.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_launch.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/quiz_review_item.dart';
import 'package:nebula_quiz_ai/features/quiz/data/models/question_model.dart';

part 'quiz_notifier.g.dart';

@Riverpod(keepAlive: false, name: 'quizNotifierProvider')
class QuizNotifier extends _$QuizNotifier {
  late final QuizLaunch _launch;

  void _refreshHomeQuietly() {
    unawaited(ref.read(homeNotifierProvider.notifier).loadCategories(silent: true));
  }

  QuizError _quizErr(Failure failure) => QuizError(
        failure.message,
        requiresRegistration: failure.code == 'REGISTER_REQUIRED',
        insufficientLives: failure.code == 'INSUFFICIENT_LIVES',
        dailyLimitExceeded: failure.code == 'DAILY_LIMIT_EXCEEDED',
      );

  GetQuestionsUseCase get _getQuestionsUseCase => ref.read(getQuestionsUseCaseProvider);
  SubmitScoreUseCase get _submitScoreUseCase => ref.read(submitScoreUseCaseProvider);
  GetDailyChallengeUseCase get _getDailyChallengeUseCase => ref.read(getDailyChallengeUseCaseProvider);
  QuizRepository get _quizRepository => ref.read(quizRepositoryProvider);
  AnalyticsService get _analytics => ref.read(analyticsServiceProvider);
  AuthRepository get _authRepository => ref.read(authRepositoryProvider);
  ProfileRepository get _profileRepository => ref.read(profileRepositoryProvider);

  QuizInProgress _copyProgress(
    QuizInProgress s, {
    int? currentIndex,
    int? secondsLeft,
    List<int?>? userAnswers,
    List<int>? hiddenOptionIndices,
    Set<int>? fiftyFiftyUsedQuestionIndices,
    Set<int>? freezeUsedQuestionIndices,
    bool? xpBoosterActive,
  }) {
    return QuizInProgress(
      questions: s.questions,
      currentIndex: currentIndex ?? s.currentIndex,
      secondsLeft: secondsLeft ?? s.secondsLeft,
      userAnswers: userAnswers ?? s.userAnswers,
      categoryId: s.categoryId,
      isDailyChallenge: s.isDailyChallenge,
      isPracticeReview: s.isPracticeReview,
      friendInviteCode: s.friendInviteCode,
      hiddenOptionIndices: hiddenOptionIndices ?? s.hiddenOptionIndices,
      fiftyFiftyUsedQuestionIndices:
          fiftyFiftyUsedQuestionIndices ?? s.fiftyFiftyUsedQuestionIndices,
      freezeUsedQuestionIndices: freezeUsedQuestionIndices ?? s.freezeUsedQuestionIndices,
      xpBoosterActive: xpBoosterActive ?? s.xpBoosterActive,
    );
  }

  Timer? _timer;
  String _categoryId = '';
  String? _scoreSubmitIdempotencyKey;

  @override
  set state(QuizState value) {
    super.state = value;
    if (value is QuizInProgress) {
      unawaited(_saveState());
    } else if (value is QuizCompleted || value is QuizError || value is QuizDailyAlreadyDone) {
      unawaited(_clearSavedState());
    }
  }

  @override
  QuizState build(QuizLaunch launch) {
    _launch = launch;
    ref.onDispose(() => _timer?.cancel());
    Future<void>.microtask(_bootstrap);
    return const QuizLoading();
  }

  Future<void> _bootstrap() async {
    final bool restored = await _tryRestoreState();
    if (restored) {
      return;
    }
    switch (_launch) {
      case QuizLaunchCategory(:final categoryId, :final difficulty):
        await loadQuestions(categoryId, difficulty);
        break;
      case QuizLaunchDaily():
        await loadDailyChallenge();
        break;
      case QuizLaunchPracticeMistakes():
        await loadPracticeMistakes();
        break;
      case QuizLaunchFriend(:final inviteCode, :final categoryId, :final questions):
        startFriendChallenge(inviteCode: inviteCode, categoryId: categoryId, questions: questions);
        break;
    }
  }

  void _resetScoreSubmitKey() {
    _scoreSubmitIdempotencyKey = null;
  }

  void startFriendChallenge({
    required String inviteCode,
    required String categoryId,
    required List<QuestionEntity> questions,
  }) {
    _resetScoreSubmitKey();
    _categoryId = categoryId;
    if (questions.isEmpty) {
      state = const QuizError('No questions');
      return;
    }
    unawaited(_analytics.logQuizStart(source: 'friend', categoryId: categoryId));
    final List<int?> answers = List<int?>.filled(questions.length, null);
    state = QuizInProgress(
      questions: questions,
      currentIndex: 0,
      secondsLeft: AppConstants.quizSecondsPerQuestion,
      userAnswers: answers,
      categoryId: categoryId,
      isDailyChallenge: false,
      isPracticeReview: false,
      friendInviteCode: inviteCode,
    );
    _startTimer();
  }

  Future<void> loadPracticeMistakes() async {
    _resetScoreSubmitKey();
    state = const QuizLoading();
    final result = await _quizRepository.getPracticeMistakes(limit: 10);
    result.fold(
      (failure) => state = _quizErr(failure),
      (bundle) {
        if (bundle.questions.isEmpty || bundle.categoryId == null || bundle.categoryId!.isEmpty) {
          state = const QuizError('No mistakes to review yet — play quizzes to build your list.');
          return;
        }
        _categoryId = bundle.categoryId!;
        unawaited(_analytics.logQuizStart(source: 'practice_mistakes', categoryId: _categoryId));
        final List<int?> answers = List<int?>.filled(bundle.questions.length, null);
        state = QuizInProgress(
          questions: bundle.questions,
          currentIndex: 0,
          secondsLeft: AppConstants.quizSecondsPerQuestion,
          userAnswers: answers,
          categoryId: _categoryId,
          isDailyChallenge: false,
          isPracticeReview: true,
        );
        _startTimer();
      },
    );
  }

  Future<void> loadDailyChallenge() async {
    _resetScoreSubmitKey();
    state = const QuizLoading();
    final result = await _getDailyChallengeUseCase();
    result.fold(
      (failure) => state = _quizErr(failure),
      (DailyChallengeOutcome outcome) {
        if (outcome is DailyChallengeAlreadyDone) {
          state = const QuizDailyAlreadyDone();
          return;
        }
        if (outcome is DailyChallengeQuestions) {
          final List<QuestionEntity> questions = outcome.questions;
          if (questions.isEmpty) {
            state = const QuizError('No questions');
            return;
          }
          unawaited(_analytics.logQuizStart(source: 'daily'));
          _categoryId = questions.first.categoryId;
          final List<int?> answers = List<int?>.filled(questions.length, null);
          state = QuizInProgress(
            questions: questions,
            currentIndex: 0,
            secondsLeft: AppConstants.quizSecondsPerQuestion,
            userAnswers: answers,
            categoryId: _categoryId,
            isDailyChallenge: true,
            isPracticeReview: false,
          );
          _startTimer();
        }
      },
    );
  }

  Future<void> loadQuestions(String categoryId, QuestionDifficulty difficulty) async {
    _resetScoreSubmitKey();
    _categoryId = categoryId;
    state = const QuizLoading();
    final result = await _getQuestionsUseCase(categoryId: categoryId, difficulty: difficulty);
    result.fold(
      (failure) => state = _quizErr(failure),
      (questions) {
        if (questions.isEmpty) {
          state = const QuizError('No questions');
          return;
        }
        unawaited(_analytics.logQuizStart(source: 'category', categoryId: categoryId));
        final List<int?> answers = List<int?>.filled(questions.length, null);
        state = QuizInProgress(
          questions: questions,
          currentIndex: 0,
          secondsLeft: AppConstants.quizSecondsPerQuestion,
          userAnswers: answers,
          categoryId: categoryId,
          isDailyChallenge: false,
          isPracticeReview: false,
        );
        _startTimer();
      },
    );
  }

  void _startTimer() {
    _timer?.cancel();
    final QuizState current = state;
    if (current is! QuizInProgress) {
      return;
    }
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      final QuizState s = state;
      if (s is! QuizInProgress) {
        t.cancel();
        return;
      }
      if (s.secondsLeft <= 1) {
        t.cancel();
        _onTimeout();
      } else {
        super.state = _copyProgress(s, secondsLeft: s.secondsLeft - 1);
      }
    });
  }

  void _onTimeout() {
    final QuizState s = state;
    if (s is! QuizInProgress) {
      return;
    }
    final List<int?> next = List<int?>.from(s.userAnswers);
    if (s.currentIndex < next.length && next[s.currentIndex] == null) {
      next[s.currentIndex] = -1;
    }
    state = _copyProgress(s, secondsLeft: 0, userAnswers: next);
    nextQuestion();
  }

  void answerQuestion(int selectedIndex) {
    final QuizState s = state;
    if (s is! QuizInProgress) {
      return;
    }
    _timer?.cancel();
    final List<int?> next = List<int?>.from(s.userAnswers);
    if (s.currentIndex < next.length) {
      next[s.currentIndex] = selectedIndex;
    }
    state = _copyProgress(s, userAnswers: next);
  }

  Future<void> nextQuestion() async {
    final QuizState s = state;
    if (s is! QuizInProgress) {
      return;
    }
    _timer?.cancel();
    if (s.currentIndex >= s.questions.length - 1) {
      await completeQuiz();
      return;
    }
    state = _copyProgress(
      s,
      currentIndex: s.currentIndex + 1,
      secondsLeft: AppConstants.quizSecondsPerQuestion,
      hiddenOptionIndices: const <int>[],
    );
    _startTimer();
  }

  static const List<String> _letters = <String>['A', 'B', 'C', 'D'];

  static String _selectedOptionLetter(int? answerIndex, int correctIndex) {
    if (answerIndex != null && answerIndex >= 0 && answerIndex < 4) {
      return _letters[answerIndex];
    }
    final int alt = correctIndex == 0 ? 1 : 0;
    return _letters[alt];
  }

  Future<void> completeQuiz() async {
    final QuizState s = state;
    if (s is! QuizInProgress) {
      return;
    }
    _timer?.cancel();
    var correct = 0;
    final List<QuizReviewItem> review = <QuizReviewItem>[];
    for (var i = 0; i < s.questions.length; i++) {
      final QuestionEntity q = s.questions[i];
      final int? ans = s.userAnswers[i];
      if (ans != null && ans >= 0 && ans == q.correctIndex) {
        correct++;
      }
      review.add(
        QuizReviewItem(
          question: q.question,
          options: List<String>.from(q.options),
          correctIndex: q.correctIndex,
          userChoiceIndex: ans,
          questionId: q.id,
          explanation: q.explanation,
        ),
      );
    }
    final int total = s.questions.length;
    final int score = correct * 10;

    if (s.friendInviteCode != null) {
      final List<Map<String, String>> answerPayload = <Map<String, String>>[];
      for (var i = 0; i < s.questions.length; i++) {
        final QuestionEntity q = s.questions[i];
        final int? ans = s.userAnswers[i];
        answerPayload.add(<String, String>{
          'questionId': q.id,
          'selectedOption': _selectedOptionLetter(ans, q.correctIndex),
        });
      }
      final int timeTakenSeconds = total * AppConstants.quizSecondsPerQuestion;
      final result = await _quizRepository.submitFriendChallenge(
        inviteCode: s.friendInviteCode!,
        answers: answerPayload,
        timeTakenSeconds: timeTakenSeconds,
      );
      result.fold(
        (failure) => state = _quizErr(failure),
        (fr) {
          unawaited(
            _analytics.logQuizComplete(
              score: score,
              totalQuestions: total,
              isDailyChallenge: false,
            ),
          );
          state = QuizCompleted(
            categoryId: _categoryId,
            score: score,
            correctCount: correct,
            totalQuestions: total,
            review: review,
            friendResult: fr,
          );
          _refreshHomeQuietly();
        },
      );
      return;
    }

    final authRes = await _authRepository.currentUser();
    final bool loggedIn = authRes.fold((_) => false, (user) => user != null);

    final List<Map<String, String>> answerPayload = <Map<String, String>>[];
    for (var i = 0; i < s.questions.length; i++) {
      final QuestionEntity q = s.questions[i];
      final int? ans = s.userAnswers[i];
      answerPayload.add(<String, String>{
        'questionId': q.id,
        'selectedOption': _selectedOptionLetter(ans, q.correctIndex),
      });
    }
    final int timeTakenSeconds = total * AppConstants.quizSecondsPerQuestion;

    if (loggedIn) {
      _scoreSubmitIdempotencyKey ??= generateQuizSubmitIdempotencyKey();
      final submitResult = await _quizRepository.submitQuiz(
        categoryId: _categoryId,
        answers: answerPayload,
        timeTakenSeconds: timeTakenSeconds,
        isDailyChallenge: s.isDailyChallenge,
        practiceReview: s.isPracticeReview,
        xpBoosterUsed: s.xpBoosterActive,
        idempotencyKey: _scoreSubmitIdempotencyKey,
      );
      submitResult.fold(
        (failure) => state = _quizErr(failure),
        (stats) {
          _resetScoreSubmitKey();
          unawaited(
            ref.read(authNotifierProvider.notifier).applyServerUserStats(
                  totalScore: stats.newTotalScore,
                  streak: stats.currentStreak,
                ),
          );
          unawaited(
            _analytics.logQuizComplete(
              score: score,
              totalQuestions: total,
              isDailyChallenge: s.isDailyChallenge,
            ),
          );
          state = QuizCompleted(
            categoryId: _categoryId,
            score: score,
            correctCount: correct,
            totalQuestions: total,
            review: review,
          );
          if (s.xpBoosterActive) {
            unawaited(ref.read(profileNotifierProvider.notifier).load(silent: true));
          }
          _refreshHomeQuietly();
        },
      );
      return;
    }

    _scoreSubmitIdempotencyKey ??= generateQuizSubmitIdempotencyKey();
    final result = await _submitScoreUseCase(
      categoryId: _categoryId,
      score: score,
      correctCount: correct,
      totalQuestions: total,
      isDailyChallenge: s.isDailyChallenge,
      idempotencyKey: _scoreSubmitIdempotencyKey,
    );
    result.fold(
      (failure) => state = _quizErr(failure),
      (_) {
        _resetScoreSubmitKey();
        unawaited(
          _analytics.logQuizComplete(
            score: score,
            totalQuestions: total,
            isDailyChallenge: s.isDailyChallenge,
          ),
        );
        state = QuizCompleted(
          categoryId: _categoryId,
          score: score,
          correctCount: correct,
          totalQuestions: total,
          review: review,
        );
        _refreshHomeQuietly();
      },
    );
  }

  bool _powerUpsAllowed(QuizInProgress s) => s.friendInviteCode == null;

  Future<String?> useFiftyFifty() async {
    final QuizState raw = state;
    if (raw is! QuizInProgress || !_powerUpsAllowed(raw)) {
      return null;
    }
    final QuizInProgress s = raw;
    if (s.userAnswers[s.currentIndex] != null) {
      return 'Answer already selected';
    }
    if (s.fiftyFiftyUsedQuestionIndices.contains(s.currentIndex)) {
      return 'Already used on this question';
    }
    final QuestionEntity? q = s.currentQuestion;
    if (q == null) {
      return null;
    }
    final result = await _profileRepository.consumePowerUp(ShopItemIds.fiftyFifty);
    return result.fold(
      (Failure failure) => failure.message,
      (inventory) {
        final List<int> wrong = <int>[];
        for (var i = 0; i < q.options.length; i++) {
          if (i != q.correctIndex) {
            wrong.add(i);
          }
        }
        wrong.shuffle(Random());
        final List<int> hidden = wrong.take(2).toList();
        final Set<int> used = Set<int>.from(s.fiftyFiftyUsedQuestionIndices)..add(s.currentIndex);
        state = _copyProgress(
          s,
          hiddenOptionIndices: hidden,
          fiftyFiftyUsedQuestionIndices: used,
        );
        ref.read(profileNotifierProvider.notifier).applyInventory(inventory);
        return null;
      },
    );
  }

  Future<String?> useTimeFreeze() async {
    final QuizState raw = state;
    if (raw is! QuizInProgress || !_powerUpsAllowed(raw)) {
      return null;
    }
    final QuizInProgress s = raw;
    if (s.userAnswers[s.currentIndex] != null) {
      return 'Answer already selected';
    }
    if (s.freezeUsedQuestionIndices.contains(s.currentIndex)) {
      return 'Already used on this question';
    }
    final result = await _profileRepository.consumePowerUp(ShopItemIds.timeFreeze);
    return result.fold(
      (Failure failure) => failure.message,
      (inventory) {
        final Set<int> used = Set<int>.from(s.freezeUsedQuestionIndices)..add(s.currentIndex);
        state = _copyProgress(
          s,
          secondsLeft: s.secondsLeft + kTimeFreezeBonusSeconds,
          freezeUsedQuestionIndices: used,
        );
        ref.read(profileNotifierProvider.notifier).applyInventory(inventory);
        return null;
      },
    );
  }

  /// Activates 2× XP for this quiz; consumed on server submit.
  String? activateXpBooster({required int ownedCount}) {
    final QuizState raw = state;
    if (raw is! QuizInProgress || !_powerUpsAllowed(raw)) {
      return null;
    }
    final QuizInProgress s = raw;
    if (s.xpBoosterActive) {
      return 'XP booster already active';
    }
    if (ownedCount <= 0) {
      return 'No XP boosters owned';
    }
    state = _copyProgress(s, xpBoosterActive: true);
    return null;
  }

  static const String _midQuizSessionKey = 'mid_quiz_session';

  Map<String, dynamic> _questionToJson(QuestionEntity q) {
    return <String, dynamic>{
      'id': q.id,
      'question': q.question,
      'options': q.options,
      'correctIndex': q.correctIndex,
      'difficulty': q.difficulty.name,
      'explanation': q.explanation,
      'categoryId': q.categoryId,
    };
  }

  Map<String, dynamic> _launchToJson(QuizLaunch launch) {
    switch (launch) {
      case QuizLaunchCategory(:final categoryId, :final difficulty):
        return <String, dynamic>{
          'type': 'category',
          'categoryId': categoryId,
          'difficulty': difficulty.name,
        };
      case QuizLaunchDaily():
        return <String, dynamic>{
          'type': 'daily',
        };
      case QuizLaunchPracticeMistakes():
        return <String, dynamic>{
          'type': 'practice_mistakes',
        };
      case QuizLaunchFriend(:final inviteCode, :final categoryId):
        return <String, dynamic>{
          'type': 'friend',
          'inviteCode': inviteCode,
          'categoryId': categoryId,
        };
    }
  }

  bool _launchesMatch(QuizLaunch current, Map<String, dynamic> savedLaunchJson) {
    final String? type = savedLaunchJson['type'] as String?;
    if (type == null) return false;
    
    switch (current) {
      case QuizLaunchCategory(:final categoryId, :final difficulty):
        return type == 'category' &&
            categoryId == savedLaunchJson['categoryId'] &&
            difficulty.name == savedLaunchJson['difficulty'];
      case QuizLaunchDaily():
        return type == 'daily';
      case QuizLaunchPracticeMistakes():
        return type == 'practice_mistakes';
      case QuizLaunchFriend(:final inviteCode, :final categoryId):
        return type == 'friend' &&
            inviteCode == savedLaunchJson['inviteCode'] &&
            categoryId == savedLaunchJson['categoryId'];
    }
  }

  Future<void> _saveState() async {
    final QuizState s = state;
    if (s is! QuizInProgress) {
      return;
    }
    try {
      final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
      
      final Map<String, dynamic> data = <String, dynamic>{
        'questions': s.questions.map(_questionToJson).toList(),
        'currentIndex': s.currentIndex,
        'secondsLeft': s.secondsLeft,
        'userAnswers': s.userAnswers,
        'categoryId': s.categoryId,
        'isDailyChallenge': s.isDailyChallenge,
        'isPracticeReview': s.isPracticeReview,
        'friendInviteCode': s.friendInviteCode,
        'hiddenOptionIndices': s.hiddenOptionIndices,
        'fiftyFiftyUsedQuestionIndices': s.fiftyFiftyUsedQuestionIndices.toList(),
        'freezeUsedQuestionIndices': s.freezeUsedQuestionIndices.toList(),
        'xpBoosterActive': s.xpBoosterActive,
        'launchJson': _launchToJson(_launch),
      };
      
      await prefs.setString(_midQuizSessionKey, jsonEncode(data));
    } catch (_) {}
  }

  Future<void> _clearSavedState() async {
    try {
      final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
      await prefs.remove(_midQuizSessionKey);
    } catch (_) {}
  }

  Future<bool> _tryRestoreState() async {
    try {
      final SharedPreferences prefs = ref.read(sharedPreferencesProvider);
      final String? jsonStr = prefs.getString(_midQuizSessionKey);
      if (jsonStr == null || jsonStr.isEmpty) {
        return false;
      }
      
      final Map<String, dynamic> data = jsonDecode(jsonStr) as Map<String, dynamic>;
      final Map<String, dynamic>? launchJson = data['launchJson'] as Map<String, dynamic>?;
      
      if (launchJson == null || !_launchesMatch(_launch, launchJson)) {
        return false;
      }
      
      final List<dynamic> questionsJson = data['questions'] as List<dynamic>;
      final List<QuestionEntity> questions = questionsJson
          .map((dynamic q) => QuestionModel.fromJson(q as Map<String, dynamic>))
          .toList();
          
      final int currentIndex = (data['currentIndex'] as num).toInt();
      final int secondsLeft = (data['secondsLeft'] as num).toInt();
      final List<int?> userAnswers = (data['userAnswers'] as List<dynamic>)
          .map((dynamic a) => a == null ? null : (a as num).toInt())
          .toList();
          
      final String categoryId = data['categoryId'] as String;
      final bool isDailyChallenge = data['isDailyChallenge'] as bool;
      final bool isPracticeReview = data['isPracticeReview'] as bool;
      final String? friendInviteCode = data['friendInviteCode'] as String?;
      
      final List<dynamic>? hiddenOptionsJson = data['hiddenOptionIndices'] as List<dynamic>?;
      final List<int> hiddenOptionIndices = hiddenOptionsJson
          ?.map((dynamic i) => (i as num).toInt())
          .toList() ??
          const <int>[];
          
      final List<dynamic>? fiftyFiftyJson = data['fiftyFiftyUsedQuestionIndices'] as List<dynamic>?;
      final Set<int> fiftyFiftyUsed = fiftyFiftyJson
          ?.map((dynamic i) => (i as num).toInt())
          .toSet() ??
          const <int>{};
          
      final List<dynamic>? freezeJson = data['freezeUsedQuestionIndices'] as List<dynamic>?;
      final Set<int> freezeUsed = freezeJson
          ?.map((dynamic i) => (i as num).toInt())
          .toSet() ??
          const <int>{};
          
      final bool xpBoosterActive = data['xpBoosterActive'] as bool? ?? false;
      
      _categoryId = categoryId;
      
      state = QuizInProgress(
        questions: questions,
        currentIndex: currentIndex,
        secondsLeft: secondsLeft,
        userAnswers: userAnswers,
        categoryId: categoryId,
        isDailyChallenge: isDailyChallenge,
        isPracticeReview: isPracticeReview,
        friendInviteCode: friendInviteCode,
        hiddenOptionIndices: hiddenOptionIndices,
        fiftyFiftyUsedQuestionIndices: fiftyFiftyUsed,
        freezeUsedQuestionIndices: freezeUsed,
        xpBoosterActive: xpBoosterActive,
      );
      
      _startTimer();
      return true;
    } catch (_) {
      await _clearSavedState();
    }
    return false;
  }
}
