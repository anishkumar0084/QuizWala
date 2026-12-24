import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

import 'package:nebula_quiz_ai/features/auth/auth_design_bypass.dart';

import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';

import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';

import 'package:nebula_quiz_ai/features/leaderboard/domain/entities/leaderboard_entity.dart';

import 'package:nebula_quiz_ai/features/leaderboard/domain/usecases/get_leaderboard_usecase.dart';

import 'package:nebula_quiz_ai/features/leaderboard/presentation/state/leaderboard_state.dart';



part 'leaderboard_notifier.g.dart';



/// When `true`, leaderboard **never** hits the server — only dummy rows for UI/design.

/// Set to `false` when you want real API data for signed-in users (and guest preview below).

const bool kLeaderboardMockOnly = false;



@Riverpod(keepAlive: false, name: 'leaderboardNotifierProvider')

class LeaderboardNotifier extends _$LeaderboardNotifier {

  GetLeaderboardUseCase get _getLeaderboardUseCase => ref.read(getLeaderboardUseCaseProvider);



  @override

  LeaderboardState build() {

    if (kLeaderboardMockOnly) {

      return LeaderboardLoaded(_designDummyEntries());

    }

    if (kAuthDesignBypass) {

      return LeaderboardLoaded(_designDummyEntries());

    }

    ref.listen<AuthState>(authNotifierProvider, (previous, next) {
      if (previous is! AuthAuthenticated && next is AuthAuthenticated) {
        Future<void>.microtask(load);
      } else if (next is AuthUnauthenticated) {
        state = LeaderboardLoaded(_designDummyEntries());
      }
    });

    final AuthState auth = ref.read(authNotifierProvider);

    if (auth is AuthAuthenticated) {

      Future<void>.microtask(load);

      return const LeaderboardLoading();

    }

    if (auth is AuthLoading) {

      return const LeaderboardLoading();

    }

    return LeaderboardLoaded(_designDummyEntries());

  }



  Future<void> load() async {

    if (kLeaderboardMockOnly) {

      state = LeaderboardLoaded(_designDummyEntries());

      return;

    }

    if (kAuthDesignBypass) {

      state = LeaderboardLoaded(_designDummyEntries());

      return;

    }

    state = const LeaderboardLoading();

    final AuthState authState = ref.read(authNotifierProvider);
    final String? studyGoalSlug = switch (authState) {
      AuthAuthenticated(:final UserEntity user) => _studyGoalSlugForApi(user),
      _ => null,
    };

    final result = await _getLeaderboardUseCase(studyGoalSlug: studyGoalSlug);

    result.fold(

      (failure) => state = LeaderboardError(failure.message),

      (entries) => state = LeaderboardLoaded(entries),

    );

  }



  /// Aligns with backend `normalizeStudyGoalSlug` fallbacks (`general` if empty).
  String _studyGoalSlugForApi(UserEntity user) {
    final String s = user.targetExam.trim().toLowerCase();
    return s.isEmpty ? 'general' : s;
  }



  /// Dummy leaderboard (HTML-style names) — no server.

  static List<LeaderboardEntryEntity> _designDummyEntries() {

    return const <LeaderboardEntryEntity>[

      LeaderboardEntryEntity(rank: 1, name: 'Sam 👑', score: 12400, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 2, name: 'Neha ⚡', score: 11820, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 3, name: 'Aarav 🎯', score: 10950, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 4, name: 'Riya 🌟', score: 9870, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 5, name: 'Kabir 🔥', score: 9420, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 6, name: 'Isha 💎', score: 8890, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 7, name: 'Veer 🚀', score: 8310, isCurrentUser: false),

      LeaderboardEntryEntity(rank: 8, name: 'Anya ✨', score: 7980, isCurrentUser: false),

    ];

  }

}


