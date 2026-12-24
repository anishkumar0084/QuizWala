import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/ad_banner_slot.dart';
import 'package:nebula_quiz_ai/features/galaxy_more/presentation/galaxy_subpage_scaffold.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/galaxy_profile_settings_card.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

class SettingsGalaxyPage extends ConsumerWidget {
  const SettingsGalaxyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ProfileState state = ref.watch(profileNotifierProvider);
    final bool saving = state is ProfileLoaded ? state.saving : false;

    return GalaxySubpageScaffold(
      title: l10n.profileSectionSettingsGalaxy,
      body: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
              padding: const EdgeInsets.only(top: 8, bottom: 20),
              children: <Widget>[
                GalaxyProfileSettingsCard(saving: saving),
              ],
            ),
          ),
          const AdBannerSlot(
            placement: AdPlacementPolicy.bannerSettings,
            padding: EdgeInsets.symmetric(vertical: 8),
          ),
        ],
      ),
    );
  }
}
