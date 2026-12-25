import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/banner_ad_widget.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';

/// Standard bottom banner slot — listens to [AdRuntimeConfig] and hides ads for Premium users.
class AdBannerSlot extends ConsumerWidget {
  const AdBannerSlot({
    super.key,
    required this.placement,
    this.padding = const EdgeInsets.only(top: AppDimensions.paddingMd),
  });

  /// Analytics / documentation label (see [AdPlacementPolicy]).
  final String placement;

  final EdgeInsets padding;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
    final ProfileState profileState = ref.watch(profileNotifierProvider);
    final bool isPremium = profileState is ProfileLoaded && profileState.profile.isPremium;
    if (isPremium || !cfg.bannerAdsEnabled || cfg.bannerUnitId.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: padding,
      child: Semantics(
        label: 'Advertisement',
        child: BannerAdWidget(adUnitId: cfg.bannerUnitId),
      ),
    );
  }
}
