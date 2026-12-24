import 'dart:async' show Timer, unawaited;
import 'package:url_launcher/url_launcher.dart';

import 'package:nebula_quiz_ai/features/profile/presentation/profile_notifier.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/ads/ad_placement_policy.dart';
import 'package:nebula_quiz_ai/core/payments/payment_checkout_service.dart';
import 'package:nebula_quiz_ai/core/payments/payment_models.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/ad_banner_slot.dart';
import 'package:nebula_quiz_ai/core/widgets/ads/rewarded_ad_flow.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/core/locale/app_locale_provider.dart';
import 'package:nebula_quiz_ai/core/constants/shop_constants.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/config/study_goal.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/target_exam_options.dart';
import 'package:nebula_quiz_ai/features/galaxy_more/presentation/achievements_overview_provider.dart';
import 'package:nebula_quiz_ai/features/galaxy_more/presentation/stats_overview_provider.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_achievement_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_inventory.dart';
import 'package:nebula_quiz_ai/features/search/domain/entities/public_user_profile.dart';
import 'package:nebula_quiz_ai/features/search/domain/entities/search_entities.dart';
import 'package:nebula_quiz_ai/features/search/presentation/search_providers.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/state/profile_state.dart';
import 'package:nebula_quiz_ai/features/profile/presentation/widgets/achievement_tile_widget.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/battle/presentation/battle_live_notifier.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/features/home/presentation/home_notifier.dart';
import 'package:nebula_quiz_ai/features/home/presentation/state/home_state.dart';
import 'package:nebula_quiz_ai/features/galaxy_more/presentation/galaxy_subpage_scaffold.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// Gem shop — rewarded ads for gems; IAP packs deferred to a later release.
class ShopGalaxyPage extends ConsumerStatefulWidget {
  const ShopGalaxyPage({super.key});

  @override
  ConsumerState<ShopGalaxyPage> createState() => _ShopGalaxyPageState();
}

class _ShopGalaxyPageState extends ConsumerState<ShopGalaxyPage> {
  String? _purchasingItemId;
  String? _purchasingGemPackId;

  Future<void> _buy(String itemId) async {
    if (_purchasingItemId != null) {
      return;
    }
    if (ref.read(authNotifierProvider) is! AuthAuthenticated) {
      if (mounted) {
        showGalaxySnackBar(context, AppLocalizations.of(context).shopSignInRequired);
      }
      return;
    }
    setState(() => _purchasingItemId = itemId);
    final String? err = await ref.read(profileNotifierProvider.notifier).purchaseShopItem(itemId);
    if (!mounted) {
      return;
    }
    setState(() => _purchasingItemId = null);
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (err != null) {
      showGalaxySnackBar(
        context,
        err.contains('Not enough gems') || err.contains('INSUFFICIENT') ? l10n.shopInsufficientGems : err,
      );
    } else {
      showGalaxySnackBar(context, l10n.shopPurchaseSuccess);
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ProfileState profileState = ref.watch(profileNotifierProvider);
    final ProfileInventory inv = profileState is ProfileLoaded
        ? profileState.profile.inventory
        : ProfileInventory.empty;
    final int gems = profileState is ProfileLoaded ? profileState.profile.gems : 0;
    final bool busy = _purchasingItemId != null || _purchasingGemPackId != null;
    final MobilePaymentsConfig payments = ref.watch(adRuntimeConfigProvider).payments;
    final List<GemPackConfig> packs = payments.gemPacks;

    Future<void> buyGemPack(String packId) async {
      if (busy) return;
      if (ref.read(authNotifierProvider) is! AuthAuthenticated) {
        if (mounted) {
          showGalaxySnackBar(context, l10n.shopSignInRequired);
        }
        return;
      }
      setState(() => _purchasingGemPackId = packId);
      final String? err = await ref.read(paymentCheckoutServiceProvider).purchaseGemPack(ref, packId);
      if (!context.mounted) return;
      setState(() => _purchasingGemPackId = null);
      if (err != null) {
        showGalaxySnackBar(context, err);
      } else {
        showGalaxySnackBar(context, l10n.shopPurchaseSuccess);
      }
    }

    final bool isHi = Localizations.localeOf(context).languageCode == 'hi';

    return DefaultTabController(
      length: 2,
      child: GalaxySubpageScaffold(
        title: l10n.shopTitle,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (profileState is ProfileLoaded)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  l10n.shopGemsBalance(gems),
                  style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.cyan),
                ),
              ),
            TabBar(
              labelStyle: GoogleFonts.exo2(fontWeight: FontWeight.w800, fontSize: 13),
              unselectedLabelStyle: GoogleFonts.exo2(fontWeight: FontWeight.w800, fontSize: 13),
              indicatorColor: QuizGalaxyTokens.cyan,
              labelColor: QuizGalaxyTokens.textPrimary,
              unselectedLabelColor: QuizGalaxyTokens.textMuted,
              dividerColor: Colors.transparent,
              tabs: <Widget>[
                Tab(text: isHi ? 'रत्न खरीदें' : 'Buy Gems'),
                Tab(text: isHi ? 'रत्न का उपयोग' : 'Use Gems'),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: TabBarView(
                children: <Widget>[
                  // Tab 1: Buy Gems
                  ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: <Widget>[
                      GalaxyMoreGlassCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: <Widget>[
                            Text(
                              l10n.shopWatchAdForGems,
                              style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
                            ),
                            const SizedBox(height: 12),
                            FilledButton.icon(
                              onPressed: () => unawaited(
                                runRewardedAdForGems(
                                  context: context,
                                  ref: ref,
                                  placement: AdPlacementPolicy.rewardedShopGems,
                                ),
                              ),
                              icon: const Icon(Icons.play_circle_outline_rounded),
                              label: Text(l10n.rewardedAdButton),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.shopGemPacks,
                        style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      if (!payments.hasAnyPaymentMethod)
                        Text(
                          l10n.shopGemPacksComingSoon,
                          style: const TextStyle(color: QuizGalaxyTokens.textMuted, height: 1.45, fontSize: 12),
                        )
                      else if (packs.isEmpty)
                        Text(
                          l10n.shopGemPacksComingSoon,
                          style: const TextStyle(color: QuizGalaxyTokens.textMuted, height: 1.45, fontSize: 12),
                        )
                      else
                        ...packs.asMap().entries.map((MapEntry<int, GemPackConfig> e) {
                          final GemPackConfig pack = e.value;
                          final String emoji = e.key == 0 ? '💎' : e.key == 1 ? '💎💎' : '💎💎💎';
                          return _GemRow(
                            emoji: emoji,
                            title: pack.label ?? '${pack.gems} Gems',
                            price: '₹${pack.priceInr}',
                            highlight: e.key == 1,
                            loading: _purchasingGemPackId == pack.id,
                            onTap: () => unawaited(buyGemPack(pack.id)),
                          );
                        }),
                      if (payments.paymentsTestMode && payments.hasAnyPaymentMethod)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            l10n.shopTestModeNote,
                            style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 11, height: 1.4),
                          ),
                        )
                      else if (payments.razorpayEnabled && payments.hasAnyPaymentMethod)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            l10n.shopBuyWebNote,
                            style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 11, height: 1.4),
                          ),
                        ),
                      const SizedBox(height: 16),
                      const AdBannerSlot(placement: AdPlacementPolicy.bannerShop),
                    ],
                  ),
                  // Tab 2: Use Gems
                  ListView(
                    padding: const EdgeInsets.only(bottom: 24),
                    children: <Widget>[
                      Text(
                        l10n.shopLivesHeader,
                        style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                          onTap: busy ? null : () => unawaited(_buy(ShopItemIds.livesRefill)),
                          child: GalaxyMoreGlassCard(
                            child: Row(
                              children: <Widget>[
                                const Text('❤️', style: TextStyle(fontSize: 28)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(l10n.shopRefill5Lives, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary)),
                                      Text(l10n.shopRefillPrice, style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 12)),
                                    ],
                                  ),
                                ),
                                if (_purchasingItemId == ShopItemIds.livesRefill)
                                  const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: QuizGalaxyTokens.cyan),
                                  )
                                else
                                  Icon(Icons.arrow_forward_ios_rounded, size: 14, color: QuizGalaxyTokens.cyan.withValues(alpha: 0.8)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l10n.shopPowerupsHeader,
                        style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      _ShopPowerRow(
                        title: l10n.shopPower5050,
                        price: l10n.shopPower5050Price,
                        owned: inv.fiftyFifty,
                        loading: _purchasingItemId == ShopItemIds.fiftyFifty,
                        onTap: busy ? null : () => unawaited(_buy(ShopItemIds.fiftyFifty)),
                      ),
                      _ShopPowerRow(
                        title: l10n.shopPowerFreeze,
                        price: l10n.shopPowerFreezePrice,
                        owned: inv.timeFreeze,
                        loading: _purchasingItemId == ShopItemIds.timeFreeze,
                        onTap: busy ? null : () => unawaited(_buy(ShopItemIds.timeFreeze)),
                      ),
                      _ShopPowerRow(
                        title: l10n.shopPowerXp,
                        price: l10n.shopPowerXpPrice,
                        badge: l10n.shopPopularBadge,
                        owned: inv.xpBooster,
                        loading: _purchasingItemId == ShopItemIds.xpBooster,
                        onTap: busy ? null : () => unawaited(_buy(ShopItemIds.xpBooster)),
                      ),
                      _ShopPowerRow(
                        title: l10n.shopPowerShield,
                        price: l10n.shopPowerShieldPrice,
                        owned: inv.streakShield,
                        loading: _purchasingItemId == ShopItemIds.streakShield,
                        onTap: busy ? null : () => unawaited(_buy(ShopItemIds.streakShield)),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        isHi ? 'दैनिक सीमा बूस्ट' : 'Daily Limit Boosts',
                        style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      _ShopPowerRow(
                        title: isHi ? '+10 अतिरिक्त प्रश्न' : '+10 Extra Questions',
                        price: '10 Gems',
                        owned: 0,
                        loading: _purchasingItemId == ShopItemIds.extraQuestionsPack,
                        onTap: busy ? null : () => unawaited(_buy(ShopItemIds.extraQuestionsPack)),
                      ),
                      _ShopPowerRow(
                        title: isHi ? '+2 लाइव बैटल' : '+2 Live Battles',
                        price: '15 Gems',
                        owned: 0,
                        loading: _purchasingItemId == ShopItemIds.extraBattlesPack,
                        onTap: busy ? null : () => unawaited(_buy(ShopItemIds.extraBattlesPack)),
                      ),
                      const SizedBox(height: 16),
                      const AdBannerSlot(placement: AdPlacementPolicy.bannerShop),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShopPowerRow extends StatelessWidget {
  const _ShopPowerRow({
    required this.title,
    required this.price,
    this.badge,
    this.owned = 0,
    this.loading = false,
    this.onTap,
  });

  final String title;
  final String price;
  final String? badge;
  final int owned;
  final bool loading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          onTap: loading ? null : onTap,
          child: GalaxyMoreGlassCard(
            child: Row(
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary)),
                      if (badge != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            badge!,
                            style: GoogleFonts.exo2(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: QuizGalaxyTokens.gold,
                            ),
                          ),
                        ),
                      if (owned > 0)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            l10n.shopOwnedCount(owned),
                            style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 11),
                          ),
                        ),
                    ],
                  ),
                ),
                if (loading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: QuizGalaxyTokens.cyan),
                  )
                else
                  Text(price, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.cyan)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GemRow extends StatelessWidget {
  const _GemRow({
    required this.emoji,
    required this.title,
    required this.price,
    this.highlight = false,
    this.loading = false,
    this.onTap,
  });

  final String emoji;
  final String title;
  final String price;
  final bool highlight;
  final bool loading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          onTap: loading ? null : onTap,
          child: GalaxyMoreGlassCard(
            child: Row(
              children: <Widget>[
                Text(emoji, style: const TextStyle(fontSize: 28)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(title, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary)),
                      if (highlight)
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            l10n.shopPopularBadge,
                            style: GoogleFonts.exo2(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: QuizGalaxyTokens.gold,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (loading)
                  const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: QuizGalaxyTokens.cyan),
                  )
                else
                  Text(price, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.cyan)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Search — live players, topics, trending from `GET /search`.
class SearchGalaxyPage extends ConsumerStatefulWidget {
  const SearchGalaxyPage({super.key});

  @override
  ConsumerState<SearchGalaxyPage> createState() => _SearchGalaxyPageState();
}

class _SearchGalaxyPageState extends ConsumerState<SearchGalaxyPage> {
  final TextEditingController _q = TextEditingController();
  Timer? _debounce;
  String _query = '';
  int _filter = 0;

  @override
  void initState() {
    super.initState();
    _q.addListener(_scheduleSearch);
  }

  void _scheduleSearch() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () {
      if (mounted) {
        setState(() => _query = _q.text.trim());
      }
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _q.removeListener(_scheduleSearch);
    _q.dispose();
    super.dispose();
  }

  bool _showPlayers() => _filter == 0 || _filter == 1;
  bool _showTopics() => _filter == 0 || _filter == 2;
  bool _showTrending() => _filter == 0 && _query.isEmpty;

  String _playerSubtitle(AppLocalizations l10n, SearchPlayer player) {
    if (player.rank != null) {
      return l10n.searchPlayerSubtitleRanked(player.rank!, player.totalScore, player.streak);
    }
    return l10n.searchPlayerSubtitleUnranked(player.totalScore, player.streak);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AsyncValue<SearchResults> async = ref.watch(searchResultsProvider(_query));

    return GalaxySubpageScaffold(
      title: l10n.searchTitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          TextField(
            controller: _q,
            style: const TextStyle(color: QuizGalaxyTokens.textPrimary),
            decoration: InputDecoration(
              hintText: l10n.searchHint,
              hintStyle: const TextStyle(color: QuizGalaxyTokens.textMuted),
              prefixIcon: const Icon(Icons.search, color: QuizGalaxyTokens.cyan),
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.06),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                _FilterChip(label: l10n.searchFilterAll, selected: _filter == 0, onTap: () => setState(() => _filter = 0)),
                _FilterChip(label: l10n.searchFilterPlayers, selected: _filter == 1, onTap: () => setState(() => _filter = 1)),
                _FilterChip(label: l10n.searchFilterTopics, selected: _filter == 2, onTap: () => setState(() => _filter = 2)),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: async.when(
              loading: () => Center(child: Text(l10n.searchLoading, style: const TextStyle(color: QuizGalaxyTokens.textMuted))),
              error: (_, __) => Center(
                child: Text(l10n.errorGeneric, style: const TextStyle(color: QuizGalaxyTokens.textMuted)),
              ),
              data: (SearchResults data) {
                final List<SearchPlayer> players = _showPlayers() ? data.players : const <SearchPlayer>[];
                final List<SearchTopic> topics = _showTopics() ? data.topics : const <SearchTopic>[];
                final List<SearchTrendingQuiz> trending = _showTrending() ? data.trending : const <SearchTrendingQuiz>[];
                final bool empty = players.isEmpty && topics.isEmpty && trending.isEmpty;

                if (empty) {
                  return Center(
                    child: Text(
                      _query.isEmpty ? l10n.searchEmptyBrowse : l10n.searchEmptyQuery,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: QuizGalaxyTokens.textMuted, height: 1.45),
                    ),
                  );
                }

                return ListView(
                  children: <Widget>[
                    if (players.isNotEmpty) ...<Widget>[
                      Text(
                        l10n.searchSectionPlayers,
                        style: GoogleFonts.exo2(fontSize: 11, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      ...players.map(
                        (SearchPlayer p) => _SearchPlayerTile(
                          playerId: p.id,
                          initials: p.initials(),
                          name: p.name,
                          sub: _playerSubtitle(l10n, p),
                          avatarUrl: p.avatarUrl,
                          onTap: () => context.push('/home/friend-profile/${p.id}'),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ] else if (_showPlayers() && _query.isNotEmpty) ...<Widget>[
                      Text(l10n.searchNoPlayers, style: const TextStyle(color: QuizGalaxyTokens.textMuted)),
                      const SizedBox(height: 16),
                    ],
                    if (topics.isNotEmpty) ...<Widget>[
                      Text(
                        l10n.searchSectionTopics,
                        style: GoogleFonts.exo2(fontSize: 11, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: topics
                            .map(
                              (SearchTopic t) => _TopicChip(
                                label: t.title,
                                onTap: () => context.go('/home/quiz/${t.id}'),
                              ),
                            )
                            .toList(),
                      ),
                      const SizedBox(height: 16),
                    ] else if (_showTopics() && _query.isNotEmpty) ...<Widget>[
                      Text(l10n.searchNoTopics, style: const TextStyle(color: QuizGalaxyTokens.textMuted)),
                      const SizedBox(height: 16),
                    ],
                    if (trending.isNotEmpty) ...<Widget>[
                      Text(
                        l10n.searchSectionTrending,
                        style: GoogleFonts.exo2(fontSize: 11, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                      ),
                      const SizedBox(height: 8),
                      ...trending.map(
                        (SearchTrendingQuiz t) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
                              onTap: () => context.go('/home/quiz/${t.categoryId}'),
                              child: GalaxyMoreGlassCard(
                                child: Row(
                                  children: <Widget>[
                                    Container(
                                      width: 44,
                                      height: 44,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        gradient: LinearGradient(
                                          colors: <Color>[
                                            QuizGalaxyTokens.purple.withValues(alpha: 0.5),
                                            QuizGalaxyTokens.cyan.withValues(alpha: 0.35),
                                          ],
                                        ),
                                      ),
                                      child: const Text('🔥', style: TextStyle(fontSize: 22)),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          Text(
                                            t.title,
                                            style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
                                          ),
                                          Text(
                                            t.playsToday > 0
                                                ? l10n.searchTrendPlaysToday(t.playsToday)
                                                : l10n.searchTrendPopular,
                                            style: const TextStyle(fontSize: 12, color: QuizGalaxyTokens.textMuted),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(Icons.chevron_right, color: QuizGalaxyTokens.textMuted),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: selected ? LinearGradient(colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan.withValues(alpha: 0.7)]) : null,
              color: selected ? null : Colors.white.withValues(alpha: 0.06),
              border: Border.all(color: selected ? Colors.transparent : QuizGalaxyTokens.glassBorder),
            ),
            child: Text(
              label,
              style: GoogleFonts.exo2(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: QuizGalaxyTokens.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopicChip extends StatelessWidget {
  const _TopicChip({required this.label, this.onTap});

  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: QuizGalaxyTokens.glassFill,
            border: Border.all(color: QuizGalaxyTokens.glassBorder),
          ),
          child: Text(label, style: GoogleFonts.exo2(fontWeight: FontWeight.w700, color: QuizGalaxyTokens.textPrimary, fontSize: 12)),
        ),
      ),
    );
  }
}

class _SearchPlayerTile extends ConsumerWidget {
  const _SearchPlayerTile({
    required this.playerId,
    required this.initials,
    required this.name,
    required this.sub,
    required this.onTap,
    this.avatarUrl,
  });

  final String playerId;
  final String initials;
  final String name;
  final String sub;
  final VoidCallback onTap;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AuthState auth = ref.watch(authNotifierProvider);
    final bool me = auth is AuthAuthenticated && auth.user.id == playerId;
    final String displayName = me ? auth.user.name : name;
    final String? avatar = me ? auth.user.avatar : avatarUrl;
    final String displayInitials;
    if (me) {
      final List<String> parts = displayName.trim().split(RegExp(r'\s+')).where((String s) => s.isNotEmpty).toList();
      if (parts.isEmpty) {
        displayInitials = '?';
      } else if (parts.length == 1) {
        displayInitials = parts.first.substring(0, 1).toUpperCase();
      } else {
        displayInitials = '${parts[0].substring(0, 1)}${parts[1].substring(0, 1)}'.toUpperCase();
      }
    } else {
      displayInitials = initials;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Ink(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: QuizGalaxyTokens.glassFill,
              border: Border.all(color: QuizGalaxyTokens.glassBorder),
            ),
            child: Row(
              children: <Widget>[
                CircleAvatar(
                  backgroundColor: QuizGalaxyTokens.purple.withValues(alpha: 0.4),
                  backgroundImage: avatar != null && avatar.trim().isNotEmpty
                      ? CachedNetworkImageProvider(avatar.trim())
                      : null,
                  child: avatar == null || avatar.trim().isEmpty
                      ? Text(displayInitials, style: GoogleFonts.exo2(fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary))
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(displayName, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary)),
                      Text(sub, style: const TextStyle(fontSize: 12, color: QuizGalaxyTokens.textMuted)),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: QuizGalaxyTokens.textMuted),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FriendProfileGalaxyPage extends ConsumerWidget {
  const FriendProfileGalaxyPage({super.key, required this.userId});

  final String userId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (userId.trim().isEmpty) {
      return GalaxySubpageScaffold(
        title: l10n.friendProfileTitle,
        body: Center(child: Text(l10n.friendProfileNotFound, style: const TextStyle(color: QuizGalaxyTokens.textMuted))),
      );
    }

    final AsyncValue<PublicUserProfile> async = ref.watch(publicUserProfileProvider(userId.trim()));
    final HomeState home = ref.watch(homeNotifierProvider);

    return GalaxySubpageScaffold(
      title: l10n.friendProfileTitle,
      body: async.when(
        loading: () => Center(child: Text(l10n.loading, style: const TextStyle(color: QuizGalaxyTokens.textMuted))),
        error: (_, __) => Center(
          child: Text(l10n.friendProfileNotFound, style: const TextStyle(color: QuizGalaxyTokens.textMuted)),
        ),
        data: (PublicUserProfile profile) {
          final String rankLabel = profile.rank != null ? '#${profile.rank}' : '—';
          final String xpLabel = profile.totalScore >= 1000
              ? '${(profile.totalScore / 1000).toStringAsFixed(1)}k'
              : '${profile.totalScore}';
          final PublicUserRecentQuiz? recent = profile.recentQuiz;
          final String? recentLine = recent != null
              ? l10n.friendRecentQuizLine(
                  recent.categoryName ?? l10n.searchTitle,
                  recent.correctCount,
                  recent.totalQuestions,
                  recent.score,
                )
              : null;

          return ListView(
            children: <Widget>[
              Center(
                child: Column(
                  children: <Widget>[
                    Container(
                      width: 72,
                      height: 72,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: <Color>[QuizGalaxyTokens.gold, QuizGalaxyTokens.red.withValues(alpha: 0.8)],
                        ),
                        border: Border.all(color: QuizGalaxyTokens.gold.withValues(alpha: 0.5), width: 2),
                      ),
                      child: profile.avatarUrl != null && profile.avatarUrl!.trim().isNotEmpty
                          ? ClipOval(
                              child: CachedNetworkImage(
                                width: 68,
                                height: 68,
                                imageUrl: profile.avatarUrl!.trim(),
                                fit: BoxFit.cover,
                                errorWidget: (_, __, ___) => Text(
                                  profile.initials(),
                                  style: GoogleFonts.exo2(fontSize: 28, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary),
                                ),
                              ),
                            )
                          : Text(
                              profile.initials(),
                              style: GoogleFonts.exo2(fontSize: 28, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary),
                            ),
                    ),
                    const SizedBox(height: 10),
                    Text(profile.name, style: GoogleFonts.exo2(fontSize: 20, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.textPrimary)),
                    Text('@${profile.handleSlug()}', style: const TextStyle(color: QuizGalaxyTokens.textMuted)),
                    if (profile.streak > 0)
                      Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(
                          l10n.searchPlayerSubtitleUnranked(profile.totalScore, profile.streak),
                          style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 12),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        if (home is HomeLoaded && home.categories.isNotEmpty) {
                          _showCategorySelector(context, ref, home.categories, profile.id, profile.name);
                        } else {
                          showGalaxySnackBar(context, l10n.battleCategoriesLoading);
                        }
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: QuizGalaxyTokens.textPrimary,
                        side: BorderSide(color: QuizGalaxyTokens.cyan.withValues(alpha: 0.5)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: Text(l10n.friendActionChallenge, style: GoogleFonts.exo2(fontWeight: FontWeight.w800)),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: () {
                        if (ref.read(adRuntimeConfigProvider).globalSearchEnabled) {
                          context.push('/home/search');
                        } else {
                          showGalaxySnackBar(context, l10n.friendAddFriendComingSoon);
                        }
                      },
                      style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12)),
                      child: Text(l10n.friendActionAddFriend, style: GoogleFonts.exo2(fontWeight: FontWeight.w800)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: <Widget>[
                  Expanded(child: _MiniStat(label: 'XP', value: xpLabel)),
                  Expanded(child: _MiniStat(label: l10n.friendStatRank, value: rankLabel)),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                l10n.friendRecentTitle,
                style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
              ),
              const SizedBox(height: 8),
              if (recentLine != null)
                GalaxyMoreGlassCard(
                  child: Row(
                    children: <Widget>[
                      const Icon(Icons.history_rounded, color: QuizGalaxyTokens.cyan),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          recentLine,
                          style: TextStyle(color: QuizGalaxyTokens.textPrimary.withValues(alpha: 0.9), height: 1.35),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Text(l10n.friendNoRecentQuiz, style: const TextStyle(color: QuizGalaxyTokens.textMuted, height: 1.45)),
            ],
          );
        },
      ),
    );
  }

  void _showCategorySelector(
    BuildContext context,
    WidgetRef ref,
    List<CategoryEntity> categories,
    String opponentId,
    String opponentName,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext ctx) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF0F0638),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(top: BorderSide(color: QuizGalaxyTokens.glassBorder)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: QuizGalaxyTokens.textMuted.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Choose Category to Challenge',
                textAlign: TextAlign.center,
                style: GoogleFonts.exo2(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: QuizGalaxyTokens.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(ctx).size.height * 0.4,
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: categories.length,
                  itemBuilder: (BuildContext _, int idx) {
                    final CategoryEntity cat = categories[idx];
                    return Card(
                      color: Colors.white.withValues(alpha: 0.05),
                      margin: const EdgeInsets.only(bottom: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(color: QuizGalaxyTokens.glassBorder),
                      ),
                      child: ListTile(
                         onTap: () {
                           Navigator.of(ctx).pop();
                           _triggerChallenge(context, ref, cat, opponentId, opponentName);
                         },
                         title: Text(
                           cat.title,
                           style: GoogleFonts.exo2(
                             fontWeight: FontWeight.w700,
                             color: QuizGalaxyTokens.textPrimary,
                           ),
                         ),
                         trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: QuizGalaxyTokens.cyan),
                       ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _triggerChallenge(
    BuildContext context,
    WidgetRef ref,
    CategoryEntity category,
    String opponentId,
    String opponentName,
  ) async {
    final String inviteCode = 'invite_${category.id}_${DateTime.now().millisecondsSinceEpoch}';

    // Show loading overlay
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext ctx) => const Center(
        child: CircularProgressIndicator(color: QuizGalaxyTokens.cyan),
      ),
    );

    try {
      final ApiClient client = ref.read(apiClientProvider);
      await client.post<dynamic>(
        '/v1/battle/challenge',
        data: <String, dynamic>{
          'opponentId': opponentId,
          'categoryId': category.id,
          'inviteCode': inviteCode,
        },
      );

      if (!context.mounted) return;
      Navigator.of(context).pop(); // dismiss loading indicator

      // Navigate to BattleScreen and start matchmaking!
      context.go('/home/battle');
      
      // Start matchmaking using our notifier
      await ref.read(battleLiveNotifierProvider.notifier).findMatch(
        mode: 'quick',
        categoryId: inviteCode,
        inviteOpponentName: opponentName,
      );
    } catch (e) {
      if (!context.mounted) return;
      Navigator.of(context).pop(); // dismiss loading
      showGalaxySnackBar(context, 'Failed to send challenge: ${e.toString()}');
    }
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return GalaxyMoreGlassCard(
      child: Column(
        children: <Widget>[
          Text(value, style: GoogleFonts.exo2(fontSize: 18, fontWeight: FontWeight.w900, color: QuizGalaxyTokens.cyan)),
          Text(label, style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 12)),
        ],
      ),
    );
  }
}

class AchievementsGalaxyPage extends ConsumerWidget {
  const AchievementsGalaxyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AsyncValue<List<ProfileAchievement>> async = ref.watch(achievementsOverviewProvider);

    return GalaxySubpageScaffold(
      title: l10n.achievementsTitle,
      body: async.when(
        loading: () => const Center(child: CircularProgressIndicator(color: QuizGalaxyTokens.cyan)),
        error: (_, __) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(achievementsOverviewProvider),
            child: Text(l10n.retry),
          ),
        ),
        data: (List<ProfileAchievement> items) {
          final int unlocked = items.where((ProfileAchievement a) => a.unlocked).length;
          final int inProgress = items.where((ProfileAchievement a) => !a.unlocked && a.progress > 0).length;
          return ListView(
            children: <Widget>[
              GalaxyMoreGlassCard(
                child: Text(
                  '${l10n.achievementsUnlocked}: $unlocked · ${l10n.achievementsLocked}: ${items.length - unlocked} · ${l10n.achievementsInProgress}: $inProgress',
                  style: const TextStyle(color: QuizGalaxyTokens.textMuted, fontSize: 12, height: 1.35),
                ),
              ),
              const SizedBox(height: 12),
              if (items.isEmpty)
                Text(l10n.emptyLeaderboard, style: const TextStyle(color: QuizGalaxyTokens.textMuted))
              else
                GalaxyAchievementTiles(items: items),
            ],
          );
        },
      ),
    );
  }
}

class StatsGalaxyPage extends StatefulWidget {
  const StatsGalaxyPage({super.key});

  @override
  State<StatsGalaxyPage> createState() => _StatsGalaxyPageState();
}

class _StatsGalaxyPageState extends State<StatsGalaxyPage> {
  int _period = 0;

  String _activityTitle(AppLocalizations l10n) {
    switch (_period) {
      case 1:
        return l10n.statsPeriodMonth;
      case 2:
        return l10n.statsPeriodAll;
      default:
        return l10n.statsActivity7d;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Consumer(
      builder: (BuildContext context, WidgetRef ref, _) {
        final AsyncValue<StatsOverview> async = ref.watch(statsOverviewProvider);
        return GalaxySubpageScaffold(
          title: l10n.statsTitle,
          body: async.when(
            loading: () => const Center(child: CircularProgressIndicator(color: QuizGalaxyTokens.cyan)),
            error: (_, __) => Center(
              child: TextButton(
                onPressed: () => ref.invalidate(statsOverviewProvider),
                child: Text(l10n.retry),
              ),
            ),
            data: (StatsOverview stats) {
              final List<int> buckets = _period == 1
                  ? stats.activityLast30Days
                  : _period == 2
                      ? stats.activityAllTime
                      : stats.activityLast7Days;
              final int maxBar = buckets.fold<int>(1, (int a, int b) => a > b ? a : b);
              return ListView(
                children: <Widget>[
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: <Widget>[
                        _FilterChip(
                          label: l10n.statsPeriodWeek,
                          selected: _period == 0,
                          onTap: () => setState(() => _period = 0),
                        ),
                        _FilterChip(
                          label: l10n.statsPeriodMonth,
                          selected: _period == 1,
                          onTap: () => setState(() => _period = 1),
                        ),
                        _FilterChip(
                          label: l10n.statsPeriodAll,
                          selected: _period == 2,
                          onTap: () => setState(() => _period = 2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: _MiniStat(
                          label: l10n.statsQuizzesPlayed,
                          value: '${stats.quizzesPlayed}',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _MiniStat(
                          label: l10n.statsAccuracy,
                          value: '${stats.accuracyPercent}%',
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _MiniStat(
                          label: l10n.leaderboardStatTotalXp,
                          value: '${stats.profile.totalScore}',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GalaxyMoreGlassCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _activityTitle(l10n),
                          style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
                        ),
                        const SizedBox(height: 12),
                        SizedBox(
                          height: 120,
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: List<Widget>.generate(7, (int i) {
                              final int count = buckets[i];
                              final double h = 12 + (count / maxBar) * 88;
                              return Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 3),
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                                      gradient: LinearGradient(
                                        begin: Alignment.bottomCenter,
                                        end: Alignment.topCenter,
                                        colors: <Color>[
                                          QuizGalaxyTokens.purple.withValues(alpha: 0.3),
                                          QuizGalaxyTokens.cyan.withValues(alpha: 0.5),
                                        ],
                                      ),
                                    ),
                                    child: SizedBox(height: h),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (stats.categoryStats.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 12),
                    Text(
                      l10n.homeGalaxySkillProgress,
                      style: GoogleFonts.exo2(fontSize: 12, fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textMuted),
                    ),
                    const SizedBox(height: 8),
                    for (final cs in stats.categoryStats.take(5))
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: GalaxyMoreGlassCard(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: <Widget>[
                              Expanded(
                                child: Text(
                                  cs.categoryName ?? cs.categoryId,
                                  style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
                                ),
                              ),
                              Text(
                                '${cs.accuracy.round()}%',
                                style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.cyan),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ],
              );
            },
          ),
        );
      },
    );
  }
}

class LanguageGalaxyPage extends ConsumerWidget {
  const LanguageGalaxyPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final Locale? localeOverride = ref.watch(appLocaleProvider);
    final Locale effective = localeOverride ?? Localizations.localeOf(context);

    Widget row(String code, String label, String flag) {
      final bool sel = effective.languageCode == code;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              ref.read(appLocaleProvider.notifier).setLocale(Locale(code));
            },
            borderRadius: BorderRadius.circular(14),
            child: Ink(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: QuizGalaxyTokens.glassFill,
                border: Border.all(color: sel ? QuizGalaxyTokens.purple : QuizGalaxyTokens.glassBorder, width: sel ? 2 : 1),
              ),
              child: Row(
                children: <Widget>[
                  Text(flag, style: const TextStyle(fontSize: 22)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(label, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary))),
                  if (sel) const Icon(Icons.check_circle, color: QuizGalaxyTokens.cyan),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return GalaxySubpageScaffold(
      title: l10n.languageTitle,
      body: ListView(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => ref.read(appLocaleProvider.notifier).setLocale(null),
                borderRadius: BorderRadius.circular(14),
                child: Ink(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: QuizGalaxyTokens.glassFill,
                    border: Border.all(color: QuizGalaxyTokens.glassBorder),
                  ),
                  child: Row(
                    children: <Widget>[
                      const Text('📱', style: TextStyle(fontSize: 22)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.profileLanguageSystem,
                          style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
                        ),
                      ),
                      if (localeOverride == null) const Icon(Icons.check_circle, color: QuizGalaxyTokens.cyan),
                    ],
                  ),
                ),
              ),
            ),
          ),
          row('en', 'English', '🇮🇳'),
          row('hi', 'हिन्दी', '🇮🇳'),
        ],
      ),
    );
  }
}

class TermsGalaxyPage extends StatelessWidget {
  const TermsGalaxyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final bool isHindi = Localizations.localeOf(context).languageCode == 'hi';
    final String description = isHindi
        ? 'हम आपकी गोपनीयता का सम्मान करते हैं। आप नीचे दिए गए बटन पर क्लिक करके हमारी आधिकारिक वेबसाइट पर हमारी पूरी गोपनीयता नीति और सेवा की शर्तें पढ़ सकते हैं।'
        : 'We value your privacy. You can read our complete Privacy Policy and Terms of Service on our official website by clicking the button below.';
    final String buttonLabel = isHindi ? 'गोपनीयता नीति खोलें' : 'Open Privacy Policy';

    return GalaxySubpageScaffold(
      title: l10n.termsScreenTitle,
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        child: GalaxyMoreGlassCard(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const Center(
                  child: Icon(
                    Icons.privacy_tip_outlined,
                    size: 64,
                    color: QuizGalaxyTokens.cyan,
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.termsPrivacy,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.exo2(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: QuizGalaxyTokens.textPrimary.withValues(alpha: 0.88),
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 32),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: QuizGalaxyTokens.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () async {
                    final Uri url = Uri.parse('https://apncodix.com/site/nebulaquiz-ai');
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url, mode: LaunchMode.externalApplication);
                    }
                  },
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: Text(
                    buttonLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FaqEntry {
  const _FaqEntry({required this.q, required this.a, required this.cat});

  final String q;
  final String a;
  final String cat;
}

class HelpGalaxyPage extends StatefulWidget {
  const HelpGalaxyPage({super.key});

  @override
  State<HelpGalaxyPage> createState() => _HelpGalaxyPageState();
}

class _HelpGalaxyPageState extends State<HelpGalaxyPage> {
  int? _open;
  int _chip = 0;

  List<_FaqEntry> _entries(AppLocalizations l10n) {
    return <_FaqEntry>[
      _FaqEntry(q: l10n.faqPasswordQ, a: l10n.faqPasswordA, cat: 'account'),
      _FaqEntry(q: l10n.faqLivesQ, a: l10n.faqLivesA, cat: 'quiz'),
      _FaqEntry(q: l10n.faqPremiumQ, a: l10n.faqPremiumA, cat: 'payment'),
      _FaqEntry(q: l10n.faqBattleQ, a: l10n.faqBattleA, cat: 'battle'),
      _FaqEntry(q: l10n.faqDataQ, a: l10n.faqDataA, cat: 'account'),
    ];
  }

  bool _match(String cat) {
    switch (_chip) {
      case 1:
        return cat == 'account';
      case 2:
        return cat == 'quiz';
      case 3:
        return cat == 'battle';
      case 4:
        return cat == 'payment';
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<_FaqEntry> all = _entries(l10n);
    final List<_FaqEntry> visible = all.where((_FaqEntry e) => _match(e.cat)).toList();
    return GalaxySubpageScaffold(
      title: l10n.helpScreenTitle,
      body: ListView(
        children: <Widget>[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: <Widget>[
                _FilterChip(label: l10n.helpChipAll, selected: _chip == 0, onTap: () => setState(() => _chip = 0)),
                _FilterChip(label: l10n.helpChipAccount, selected: _chip == 1, onTap: () => setState(() => _chip = 1)),
                _FilterChip(label: l10n.helpChipQuiz, selected: _chip == 2, onTap: () => setState(() => _chip = 2)),
                _FilterChip(label: l10n.helpChipBattle, selected: _chip == 3, onTap: () => setState(() => _chip = 3)),
                _FilterChip(label: l10n.helpChipPayment, selected: _chip == 4, onTap: () => setState(() => _chip = 4)),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...List<Widget>.generate(visible.length, (int idx) {
            final _FaqEntry e = visible[idx];
            final int globalIndex = all.indexOf(e);
            return _FaqTile(
              i: globalIndex,
              open: _open,
              q: e.q,
              a: e.a,
              onTap: () => setState(() => _open = _open == globalIndex ? null : globalIndex),
            );
          }),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  const _FaqTile({required this.i, required this.open, required this.q, required this.a, required this.onTap});

  final int i;
  final int? open;
  final String q;
  final String a;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bool on = open == i;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: GalaxyMoreGlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(child: Text(q, style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary))),
                    Icon(on ? Icons.expand_less : Icons.expand_more, color: QuizGalaxyTokens.textMuted),
                  ],
                ),
                if (on) ...<Widget>[
                  const SizedBox(height: 8),
                  Text(a, style: const TextStyle(color: QuizGalaxyTokens.textMuted, height: 1.45)),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EditProfileGalaxyPage extends ConsumerStatefulWidget {
  const EditProfileGalaxyPage({super.key});

  @override
  ConsumerState<EditProfileGalaxyPage> createState() => _EditProfileGalaxyPageState();
}

class _EditProfileGalaxyPageState extends ConsumerState<EditProfileGalaxyPage> {
  final TextEditingController _name = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  String _exam = 'neet';
  bool _seeded = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  InputDecoration _dec(AppLocalizations l10n, String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: QuizGalaxyTokens.textMuted),
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.06),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    );
  }

  void _seedFromProfile(ProfileLoaded loaded) {
    if (_seeded) {
      return;
    }
    _seeded = true;
    _name.text = loaded.profile.name;
    final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
    final List<StudyGoal> studyGoals = cfg.studyGoals;
    final String targetExam = loaded.profile.targetExam.trim();
    if (targetExam.isNotEmpty && studyGoals.any((StudyGoal g) => g.slug == targetExam)) {
      _exam = targetExam;
    } else if (studyGoals.isNotEmpty) {
      _exam = studyGoals.first.slug;
    } else {
      _exam = 'general';
    }
  }

  Future<void> _pickAndUploadAvatar(AppLocalizations l10n) async {
    final XFile? x = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 88,
    );
    if (x == null || !mounted) {
      return;
    }
    final List<int> bytes = await x.readAsBytes();
    final String fn = x.name.trim().isNotEmpty ? x.name.trim() : 'avatar.jpg';
    final bool ok = await ref.read(profileNotifierProvider.notifier).uploadAvatarBytes(bytes, filename: fn);
    if (!mounted) {
      return;
    }
    showGalaxySnackBar(context, ok ? l10n.profileSaved : l10n.avatarUploadFailed);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final ProfileState ps = ref.watch(profileNotifierProvider);
    final AdRuntimeConfig adRuntime = ref.watch(adRuntimeConfigProvider);
    final List<StudyGoal> studyGoals = adRuntime.studyGoals;

    if (ps is ProfileLoading || ps is ProfileInitial) {
      return GalaxySubpageScaffold(
        title: l10n.editProfileTitle,
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    if (ps is ProfileError) {
      return GalaxySubpageScaffold(
        title: l10n.editProfileTitle,
        body: Center(child: Text(ps.message, style: const TextStyle(color: QuizGalaxyTokens.textMuted))),
      );
    }

    if (ps is ProfileLoaded) {
      _seedFromProfile(ps);
    }

    final bool saving = ps is ProfileLoaded && ps.saving;
    final bool canEdit = ps is ProfileLoaded && !saving;

    return GalaxySubpageScaffold(
      title: l10n.editProfileTitle,
      body: ListView(
        children: <Widget>[
          TextButton.icon(
            onPressed: saving ? null : () => _pickAndUploadAvatar(l10n),
            icon: const Icon(Icons.photo_camera_back_outlined, color: QuizGalaxyTokens.cyan),
            label: Text(l10n.profileChangePhoto, style: const TextStyle(color: QuizGalaxyTokens.cyan)),
          ),
          const SizedBox(height: 6),
          TextField(
            controller: _name,
            enabled: canEdit,
            style: const TextStyle(color: QuizGalaxyTokens.textPrimary),
            decoration: _dec(l10n, l10n.editProfileFullName),
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            key: ValueKey<String>('exam_$_exam'),
            initialValue: _exam,
            dropdownColor: QuizGalaxyTokens.bg0,
            style: const TextStyle(color: QuizGalaxyTokens.textPrimary),
            decoration: _dec(l10n, l10n.editProfileExam),
            items: studyGoals
                .map(
                  (StudyGoal c) => DropdownMenuItem<String>(
                    value: c.slug,
                    child: Text(targetExamLabel(l10n, c.slug, studyGoals)),
                  ),
                )
                .toList(),
            onChanged: canEdit ? (String? v) => setState(() => _exam = v ?? _exam) : null,
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: !canEdit
                ? null
                : () async {
                    final String nm = _name.text.trim();
                    if (nm.length < 2) {
                      showGalaxySnackBar(context, l10n.validationProfileNameLength);
                      return;
                    }
                    final bool ok = await ref.read(profileNotifierProvider.notifier).saveProfileDetails(
                          fullName: nm,
                          studyGoalSlug: _exam,
                        );
                    if (!context.mounted) {
                      return;
                    }
                    if (ok) {
                      showGalaxySnackBar(context, l10n.profileSaved);
                      context.pop();
                    } else {
                      showGalaxySnackBar(context, l10n.profileSaveFailed);
                    }
                  },
            child: saving
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l10n.editProfileSave),
          ),
        ],
      ),
    );
  }
}

class SubscriptionGalaxyPage extends ConsumerStatefulWidget {
  const SubscriptionGalaxyPage({super.key});

  @override
  ConsumerState<SubscriptionGalaxyPage> createState() => _SubscriptionGalaxyPageState();
}

class _SubscriptionGalaxyPageState extends ConsumerState<SubscriptionGalaxyPage> {
  String? _buyingPlanId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final MobilePaymentsConfig payments = ref.watch(adRuntimeConfigProvider).payments;
    final List<SubscriptionPlanConfig> plans = payments.subscriptionPlans;

    return GalaxySubpageScaffold(
      title: l10n.subscriptionTitle,
      body: ListView(
        padding: const EdgeInsets.only(top: 24, bottom: 24),
        children: <Widget>[
          Center(
            child: Column(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: QuizGalaxyTokens.purple.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: QuizGalaxyTokens.purple.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    size: 36,
                    color: QuizGalaxyTokens.gold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.subscriptionHeadline,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.exo2(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    color: QuizGalaxyTokens.textPrimary,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          if (plans.isEmpty)
            Text(
              l10n.shopGemPacksComingSoon,
              style: const TextStyle(color: QuizGalaxyTokens.textMuted, height: 1.45),
            )
          else
            ...plans.map((SubscriptionPlanConfig plan) {
              final List<String> bullets = plan.planType == 'pro'
                  ? <String>[
                      l10n.subBulletPro1,
                      l10n.subBulletPro2,
                      l10n.subBulletPro3,
                      l10n.subBulletPro4,
                      l10n.subBulletPro5,
                    ]
                  : <String>[
                      l10n.subBulletPrem1,
                      l10n.subBulletPrem2,
                      l10n.subBulletPrem3,
                      l10n.subBulletPrem4,
                      l10n.subBulletPrem5,
                    ];
              return _PlanCard(
                title: plan.planType == 'pro' ? l10n.subPlanPro : l10n.subPlanPremium,
                price: '₹${plan.priceInr}',
                bullets: bullets,
                planType: plan.planType,
                loading: _buyingPlanId == plan.id,
                onSubscribe: payments.hasAnyPaymentMethod
                    ? () => unawaited(_buyPlan(plan.id))
                    : null,
              );
            }),
        ],
      ),
    );
  }

  Future<void> _buyPlan(String planId) async {
    if (_buyingPlanId != null) return;
    if (ref.read(authNotifierProvider) is! AuthAuthenticated) {
      if (mounted) {
        showGalaxySnackBar(context, AppLocalizations.of(context).shopSignInRequired);
      }
      return;
    }
    setState(() => _buyingPlanId = planId);
    final String? err = await ref.read(paymentCheckoutServiceProvider).purchaseSubscription(ref, planId);
    if (!mounted) return;
    setState(() => _buyingPlanId = null);
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (err != null) {
      showGalaxySnackBar(context, err);
    } else {
      showGalaxySnackBar(context, l10n.shopPurchaseSuccess);
    }
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.title,
    required this.price,
    required this.bullets,
    required this.planType,
    this.loading = false,
    this.onSubscribe,
  });

  final String title;
  final String price;
  final List<String> bullets;
  final String planType;
  final bool loading;
  final VoidCallback? onSubscribe;

  @override
  Widget build(BuildContext context) {
    final bool isPro = planType == 'pro';
    final Color primaryColor = isPro ? QuizGalaxyTokens.pink : QuizGalaxyTokens.purple;
    final Color accentColor = isPro ? QuizGalaxyTokens.gold : QuizGalaxyTokens.cyan;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
              color: QuizGalaxyTokens.bgMid,
              border: Border.all(
                color: primaryColor.withValues(alpha: 0.4),
                width: isPro ? 2.0 : 1.2,
              ),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: primaryColor.withValues(alpha: 0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            title,
                            style: GoogleFonts.exo2(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: isPro ? QuizGalaxyTokens.gold : QuizGalaxyTokens.textPrimary,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: primaryColor.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              isPro ? "ULTIMATE PLAN" : "POPULAR CHOICE",
                              style: GoogleFonts.exo2(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: primaryColor,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          Text(
                            price,
                            style: GoogleFonts.exo2(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              color: QuizGalaxyTokens.textPrimary,
                            ),
                          ),
                          Text(
                            "/ month",
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: QuizGalaxyTokens.textMuted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: QuizGalaxyTokens.glassBorder, height: 1),
                  const SizedBox(height: 16),
                  ...bullets.map(
                    (String s) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.only(top: 2),
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: accentColor.withValues(alpha: 0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.check,
                              size: 12,
                              color: accentColor,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              s,
                              style: GoogleFonts.outfit(
                                fontSize: 14,
                                color: QuizGalaxyTokens.textPrimary,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (onSubscribe != null) ...<Widget>[
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      height: 48,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24),
                        gradient: LinearGradient(
                          colors: isPro
                              ? <Color>[QuizGalaxyTokens.pink, QuizGalaxyTokens.gold]
                              : <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.cyan],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: primaryColor.withValues(alpha: 0.35),
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: loading ? null : onSubscribe,
                          borderRadius: BorderRadius.circular(24),
                          child: Center(
                            child: loading
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: Colors.white,
                                    ),
                                  )
                                : Text(
                                    AppLocalizations.of(context).subSubscribeCta,
                                    style: GoogleFonts.exo2(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 16,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Positioned(
            top: -10,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isPro
                      ? <Color>[QuizGalaxyTokens.gold, const Color(0xFFD97706)]
                      : <Color>[QuizGalaxyTokens.purple, const Color(0xFF6D28D9)],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: const <BoxShadow>[
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                isPro ? "BEST VALUE" : "POPULAR",
                style: GoogleFonts.exo2(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
