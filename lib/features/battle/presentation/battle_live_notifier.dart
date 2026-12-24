import 'dart:async' show Timer;

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_state.dart';
import 'package:nebula_quiz_ai/features/quiz/data/models/question_model.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/question_entity.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

/// GET `/battle/stats` — players connected to live battle namespace.
final battleOnlineCountProvider = FutureProvider.autoDispose<int>((Ref ref) async {
  final ApiClient client = ref.watch(apiClientProvider);
  final Response<dynamic> res = await client.get<dynamic>(ApiConstants.battleStats);
  final Object? data = res.data;
  if (data is Map<String, dynamic>) {
    return (data['onlineInBattle'] as num?)?.toInt() ?? 0;
  }
  return 0;
});

final battleLiveNotifierProvider = NotifierProvider<BattleLiveNotifier, BattleLiveState>(BattleLiveNotifier.new);

class BattleLiveNotifier extends Notifier<BattleLiveState> {
  io.Socket? _socket;
  Timer? _tick;

  @override
  BattleLiveState build() {
    ref.onDispose(() {
      _tick?.cancel();
      _opponentDisconnectTimer?.cancel();
      _disposeSocket();
    });
    return const BattleLiveState();
  }

  void _disposeSocket() {
    _socket?.disconnect();
    _socket?.dispose();
    _socket = null;
  }

  String _socketUrl() {
    final Uri u = Uri.parse(ApiConstants.baseUrl);
    final String port = u.hasPort ? ':${u.port}' : '';
    return '${u.scheme}://${u.host}$port/battle';
  }

  Future<void> findMatch({
    required String mode,
    required String? categoryId,
    String? inviteOpponentName,
  }) async {
    final AuthLocalDataSource authLocal = ref.read(authLocalDataSourceProvider);
    final String? token = await authLocal.getToken();
    if (token == null || token.isEmpty) {
      state = state.copyWith(
        phase: BattleLivePhase.idle,
        errorMessage: 'Sign in to play live battles.',
      );
      return;
    }

    final AuthState auth = ref.read(authNotifierProvider);
    final String? myId = auth is AuthAuthenticated ? auth.user.id : null;

    state = state.copyWith(
      phase: BattleLivePhase.connecting,
      myUserId: myId,
      inviteOpponentName: inviteOpponentName,
      clearError: true,
      clearQuestion: true,
      clearLastResult: true,
    );

    final String socketPath = ApiConstants.baseUrl.contains('apncodix.com')
        ? '/v1/socket.io/'
        : '/socket.io/';

    _disposeSocket();
    final io.Socket socket = io.io(
      _socketUrl(),
      io.OptionBuilder()
          .setPath(socketPath)
          .setTransports(<String>['websocket'])
          .setAuth(<String, dynamic>{'token': token})
          .enableAutoConnect()
          .build(),
    );
    _socket = socket;

    socket.onConnect((_) {
      state = state.copyWith(phase: BattleLivePhase.finding);
      socket.emit('battle:find_match', <String, dynamic>{
        'mode': mode,
        'categoryId': categoryId,
      });
    });

    socket.onConnectError((dynamic e) {
      state = state.copyWith(
        phase: BattleLivePhase.idle,
        errorMessage: 'Connection failed: ${e.toString()}',
      );
      _disposeSocket();
    });

    socket.on('battle:matched', _onMatched);
    socket.on('battle:ready', _onReady);
    socket.on('battle:question', _onQuestion);
    socket.on('battle:question_result', _onQuestionResult);
    socket.on('battle:opponent_progress', _onOpponentProgress);
    socket.on('battle:finished', _onFinished);
    socket.on('battle:error', _onError);
    socket.on('battle:opponent_disconnected', _onOpponentDisconnected);
    socket.on('battle:opponent_reconnected', _onOpponentReconnected);
    socket.on('battle:reconnected_state', _onReconnectedState);

    socket.onDisconnect((_) {
      if (state.phase == BattleLivePhase.playing) {
        state = state.copyWith(isReconnecting: true);
      } else if (state.phase != BattleLivePhase.finished && state.phase != BattleLivePhase.idle) {
        state = state.copyWith(
          phase: BattleLivePhase.idle,
          errorMessage: state.errorMessage ?? 'Disconnected',
        );
      }
    });
  }

  void _onMatched(dynamic raw) {
    if (raw is! Map) {
      return;
    }
    final Map<String, dynamic> m = Map<String, dynamic>.from(raw);
    final Map<String, dynamic>? opp = m['opponent'] is Map
        ? Map<String, dynamic>.from(m['opponent'] as Map)
        : null;
    state = state.copyWith(
      phase: BattleLivePhase.countdown,
      roomId: m['roomId'] as String?,
      opponentName: opp?['name'] as String? ?? 'Opponent',
      opponentUserId: opp?['userId'] as String?,
      categoryName: m['categoryName'] as String?,
      mode: m['mode'] as String?,
      questionCount: (m['questionCount'] as num?)?.toInt() ?? 0,
      secondsPerQuestion: (m['secondsPerQuestion'] as num?)?.toInt() ?? 30,
      suddenDeath: m['suddenDeath'] as bool? ?? false,
      clearQuestion: true,
      clearLastResult: true,
    );
  }

  void _onReady(dynamic raw) {
    /* Server kicks off questions ~5s later; optional UI can read countdown. */
    if (raw is Map && raw['countdown'] != null) {
      /* no-op: play screen shows loading until first question */
    }
  }

  void _onQuestion(dynamic raw) {
    _tick?.cancel();
    if (raw is! Map) {
      return;
    }
    final Map<String, dynamic> m = Map<String, dynamic>.from(raw);
    final Map<String, dynamic>? qMap = m['question'] is Map
        ? Map<String, dynamic>.from(m['question'] as Map)
        : null;
    QuestionEntity? q;
    if (qMap != null) {
      try {
        q = QuestionModel.fromJson(qMap);
      } catch (_) {
        q = null;
      }
    }
    final int secs = (m['seconds'] as num?)?.toInt() ?? state.secondsPerQuestion;
    state = state.copyWith(
      phase: BattleLivePhase.playing,
      roundIndex: (m['questionNumber'] as num?)?.toInt() ?? 1,
      roundTotal: (m['total'] as num?)?.toInt() ?? 1,
      secondsLeft: secs,
      currentQuestion: q,
      clearLastResult: true,
    );
    int left = secs;
    _tick = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      left -= 1;
      if (left <= 0) {
        t.cancel();
        state = state.copyWith(secondsLeft: 0);
        return;
      }
      state = state.copyWith(secondsLeft: left);
    });
  }

  void _onQuestionResult(dynamic raw) {
    if (raw is! Map) {
      return;
    }
    final Map<String, dynamic> m = Map<String, dynamic>.from(raw);
    final Map<String, dynamic>? scores = m['scores'] is Map
        ? Map<String, dynamic>.from(m['scores'] as Map)
        : null;
    int yours = state.yourScore;
    int opp = state.opponentScore;
    final String? uid = state.myUserId;
    final String? oid = state.opponentUserId;
    if (scores != null && uid != null && oid != null) {
      yours = (scores[uid] as num?)?.toInt() ?? yours;
      opp = (scores[oid] as num?)?.toInt() ?? opp;
    }
    state = state.copyWith(
      lastCorrectIndex: (m['correctIndex'] as num?)?.toInt(),
      lastExplanation: m['explanation'] as String?,
      yourScore: yours,
      opponentScore: opp,
    );
  }

  void _onOpponentProgress(dynamic _) {
    /* Could pulse UI; keep state unchanged. */
  }

  void _onFinished(dynamic raw) {
    _tick?.cancel();
    if (raw is! Map) {
      return;
    }
    final Map<String, dynamic> m = Map<String, dynamic>.from(raw);
    state = state.copyWith(
      phase: BattleLivePhase.finished,
      youWon: m['youWon'] as bool?,
      yourScore: (m['yourScore'] as num?)?.toInt() ?? state.yourScore,
      opponentScore: (m['opponentScore'] as num?)?.toInt() ?? state.opponentScore,
      xpEarned: (m['xpEarned'] as num?)?.toInt() ?? 0,
      byDisconnect: m['byDisconnect'] as bool? ?? false,
      clearQuestion: true,
    );
    _disposeSocket();
  }

  void _onError(dynamic raw) {
    String msg = 'Battle error';
    if (raw is Map && raw['message'] != null) {
      msg = raw['message'].toString();
    }
    state = state.copyWith(phase: BattleLivePhase.idle, errorMessage: msg);
    _disposeSocket();
  }

  void submitAnswer(int selectedIndex) {
    final String? rid = state.roomId;
    final QuestionEntity? q = state.currentQuestion;
    final io.Socket? s = _socket;
    if (rid == null || q == null || s == null) {
      return;
    }
    s.emit('battle:answer', <String, dynamic>{
      'roomId': rid,
      'questionId': q.id,
      'selectedIndex': selectedIndex,
    });
  }

  void cancelMatchmaking() {
    _tick?.cancel();
    _opponentDisconnectTimer?.cancel();
    _socket?.emit('battle:cancel_match');
    _disposeSocket();
    state = const BattleLiveState();
  }

  /// After viewing results; clears socket state for next match.
  void resetSession() {
    _tick?.cancel();
    _opponentDisconnectTimer?.cancel();
    state = const BattleLiveState();
  }

  Timer? _opponentDisconnectTimer;

  void _onOpponentDisconnected(dynamic raw) {
    _opponentDisconnectTimer?.cancel();
    state = state.copyWith(
      opponentDisconnected: true,
      opponentDisconnectSecondsLeft: 10,
    );
    
    int left = 10;
    _opponentDisconnectTimer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      left -= 1;
      if (left <= 0) {
        t.cancel();
        state = state.copyWith(
          opponentDisconnected: false,
          opponentDisconnectSecondsLeft: 0,
        );
        return;
      }
      state = state.copyWith(opponentDisconnectSecondsLeft: left);
    });
  }

  void _onOpponentReconnected(dynamic _) {
    _opponentDisconnectTimer?.cancel();
    state = state.copyWith(
      opponentDisconnected: false,
      opponentDisconnectSecondsLeft: 0,
    );
  }

  void _onReconnectedState(dynamic raw) {
    _tick?.cancel();
    _opponentDisconnectTimer?.cancel();
    
    if (raw is! Map) {
      return;
    }
    final Map<String, dynamic> m = Map<String, dynamic>.from(raw);
    
    final Map<String, dynamic>? opp = m['opponent'] is Map
        ? Map<String, dynamic>.from(m['opponent'] as Map)
        : null;
        
    final Map<String, dynamic>? qMap = m['currentQuestion'] is Map
        ? Map<String, dynamic>.from(m['currentQuestion'] as Map)
        : null;
        
    QuestionEntity? q;
    if (qMap != null) {
      try {
        q = QuestionModel.fromJson(qMap);
      } catch (_) {}
    }
    
    final String? uid = state.myUserId;
    final String? oid = opp?['userId'] as String?;
    final Map<String, dynamic>? scores = m['scores'] is Map
        ? Map<String, dynamic>.from(m['scores'] as Map)
        : null;
        
    int yours = 0;
    int oppScore = 0;
    if (scores != null && uid != null && oid != null) {
      yours = (scores[uid] as num?)?.toInt() ?? yours;
      oppScore = (scores[oid] as num?)?.toInt() ?? oppScore;
    }
    
    final int secs = (m['secondsLeft'] as num?)?.toInt() ?? state.secondsPerQuestion;
    
    state = state.copyWith(
      phase: BattleLivePhase.playing,
      roomId: m['roomId'] as String?,
      opponentName: opp?['name'] as String? ?? 'Opponent',
      opponentUserId: oid,
      categoryName: m['categoryName'] as String?,
      mode: m['mode'] as String?,
      questionCount: (m['questionCount'] as num?)?.toInt() ?? 0,
      secondsPerQuestion: (m['secondsPerQuestion'] as num?)?.toInt() ?? 30,
      suddenDeath: m['suddenDeath'] as bool? ?? false,
      roundIndex: (m['roundIndex'] as num?)?.toInt() ?? 1,
      roundTotal: (m['roundTotal'] as num?)?.toInt() ?? 1,
      secondsLeft: secs,
      currentQuestion: q,
      yourScore: yours,
      opponentScore: oppScore,
      isReconnecting: false,
      opponentDisconnected: false,
      opponentDisconnectSecondsLeft: 0,
      clearLastResult: true,
    );
    
    int left = secs;
    _tick = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      left -= 1;
      if (left <= 0) {
        t.cancel();
        state = state.copyWith(secondsLeft: 0);
        return;
      }
      state = state.copyWith(secondsLeft: left);
    });
  }
}
