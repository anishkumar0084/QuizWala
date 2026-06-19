import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_icons.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/state/leaderboard_state.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/leaderboard_notifier.dart';
import 'package:nebula_quiz_ai/features/leaderboard/presentation/widgets/galaxy_leaderboard_widgets.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_empty_widget.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_error_widget.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/ad_banner_slot.dart';
import 'package:nebula_quiz_ai/core/widgets/common/qw_loading.dart';

class LeaderboardScreen extends ConsumerStatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  ConsumerState<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends ConsumerState<LeaderboardScreen> {
  int _filterIndex = 0;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final LeaderboardState state = ref.watch(leaderboardNotifierProvider);
    final LeaderboardNotifier leaderboardNotifier = ref.read(leaderboardNotifierProvider.notifier);
    final ProfileState profileState = ref.watch(profileNotifierProvider);
    final int streak = profileState is ProfileLoaded ? profileState.profile.streak : 0;
    final int badges = profileState is ProfileLoaded
        ? profileState.achievements.where((e) => e.unlocked).length
        : 0;

    return Scaffold(
      extendBody: true,
      body: GalaxyShellBackground(
        child: SafeArea(
          bottom: false,
          child: Builder(
            builder: (BuildContext context) {
              if (state is LeaderboardLoading) {
                return QwLoading(message: l10n.loading);
              }
              if (state is LeaderboardError) {
                return QwErrorWidget(
                  message: state.message,
                  onRetry: () => leaderboardNotifier.load(),
                );
              }
              if (state is LeaderboardLoaded) {
                if (state.entries.isEmpty) {
                  return QwEmptyWidget(message: l10n.emptyLeaderboard, iconKind: GalaxyIconKind.trophy);
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    Expanded(
                      child: GalaxyLeaderboardBody(
                        entries: state.entries,
                        filterIndex: _filterIndex,
                        streakForCurrentUser: streak,
                        badgesForCurrentUser: badges,
                        onFilterChanged: (int i) => setState(() => _filterIndex = i),
                      ),
                    ),
                    const AdBannerSlot(placement: AdPlacementPolicy.bannerLeaderboard),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}
