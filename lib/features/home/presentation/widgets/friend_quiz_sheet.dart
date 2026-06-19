import 'dart:async' show unawaited;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_primary_button.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/quiz/domain/entities/friend_challenge_entities.dart';
import 'package:nebula_quiz_ai/features/quiz/presentation/friend_quiz_launch_args.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

Future<void> showFriendQuizBottomSheet(
  BuildContext context, {
  required List<CategoryEntity> categories,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (BuildContext ctx) => FriendQuizSheet(categories: categories),
  );
}

class FriendQuizSheet extends ConsumerStatefulWidget {
  const FriendQuizSheet({super.key, required this.categories});

  final List<CategoryEntity> categories;

  @override
  ConsumerState<FriendQuizSheet> createState() => _FriendQuizSheetState();
}

class _FriendQuizSheetState extends ConsumerState<FriendQuizSheet> with SingleTickerProviderStateMixin {
  late final TabController _tab = TabController(length: 2, vsync: this);
  String? _selectedCategoryId;
  final TextEditingController _codeCtrl = TextEditingController();
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    if (widget.categories.isNotEmpty) {
      _selectedCategoryId = widget.categories.first.id;
    }
  }

  @override
  void dispose() {
    _tab.dispose();
    _codeCtrl.dispose();
    super.dispose();
  }

  Future<void> _create() async {
    final String? id = _selectedCategoryId;
    if (id == null || id.isEmpty) {
      return;
    }
    setState(() => _loading = true);
    final result = await ref.read(quizRepositoryProvider).createFriendChallenge(categoryId: id);
    if (!mounted) {
      return;
    }
    setState(() => _loading = false);
    result.fold(
      (failure) {
        showGalaxySnackBar(context, failure.message);
      },
      (created) {
        unawaited(_showInviteThenStartQuiz(created));
      },
    );
  }

  Future<void> _showInviteThenStartQuiz(FriendChallengeCreateResult created) async {
    final AppLocalizations l10n = AppLocalizations.of(context);
    await showDialog<void>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        backgroundColor: const Color(0xFF12064A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          side: BorderSide(color: QuizGalaxyTokens.purple.withValues(alpha: 0.4)),
        ),
        title: Text(
          l10n.friendQuizInviteCode,
          style: GoogleFonts.exo2(fontWeight: FontWeight.w800, color: QuizGalaxyTokens.textPrimary),
        ),
        content: SelectableText(
          created.inviteCode,
          style: GoogleFonts.exo2(
            fontSize: 28,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            color: QuizGalaxyTokens.cyan,
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text(
              l10n.friendQuizStartPlay,
              style: GoogleFonts.exo2(color: QuizGalaxyTokens.cyan, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    if (!mounted) {
      return;
    }
    Navigator.of(context).pop();
    if (!mounted) {
      return;
    }
    context.push(
      '/home/friend-quiz',
      extra: FriendQuizLaunchArgs(
        inviteCode: created.inviteCode,
        categoryId: created.categoryId,
        questions: created.questions,
      ),
    );
  }

  Future<void> _join() async {
    final String code = _codeCtrl.text.trim().toUpperCase();
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (code.length < 6) {
      showGalaxySnackBar(context, l10n.friendQuizCodeHint);
      return;
    }
    setState(() => _loading = true);
    final result = await ref.read(quizRepositoryProvider).joinFriendChallenge(code);
    if (!mounted) {
      return;
    }
    setState(() => _loading = false);
    result.fold(
      (failure) => showGalaxySnackBar(context, failure.message),
      (joined) {
        if (joined.youAlreadySubmitted) {
          showGalaxySnackBar(context, l10n.friendQuizAlreadySubmitted);
          return;
        }
        Navigator.of(context).pop();
        context.push(
          '/home/friend-quiz',
          extra: FriendQuizLaunchArgs(
            inviteCode: joined.inviteCode,
            categoryId: joined.categoryId,
            questions: joined.questions,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final double bottom = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(12, 0, 12, MediaQuery.paddingOf(context).bottom + 12 + bottom),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[Color(0xFA12064A), Color(0xFC07021A)],
          ),
          border: Border.all(color: QuizGalaxyTokens.purple.withValues(alpha: 0.35)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const SizedBox(height: 10),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            const SizedBox(height: 12),
            TabBar(
              controller: _tab,
              indicatorColor: QuizGalaxyTokens.cyan,
              labelColor: QuizGalaxyTokens.textPrimary,
              unselectedLabelColor: QuizGalaxyTokens.textMuted,
              labelStyle: GoogleFonts.exo2(fontWeight: FontWeight.w800, fontSize: 13),
              tabs: <Widget>[
                Tab(text: l10n.friendQuizSheetCreate),
                Tab(text: l10n.friendQuizSheetJoin),
              ],
            ),
            SizedBox(
              height: 320,
              child: TabBarView(
                controller: _tab,
                children: <Widget>[
                  _CreateTab(
                    l10n: l10n,
                    categories: widget.categories,
                    selectedId: _selectedCategoryId,
                    loading: _loading,
                    onCategoryChanged: (String? v) => setState(() => _selectedCategoryId = v),
                    onCreate: _create,
                  ),
                  _JoinTab(
                    l10n: l10n,
                    controller: _codeCtrl,
                    loading: _loading,
                    onJoin: _join,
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

class _CreateTab extends StatelessWidget {
  const _CreateTab({
    required this.l10n,
    required this.categories,
    required this.selectedId,
    required this.loading,
    required this.onCategoryChanged,
    required this.onCreate,
  });

  final AppLocalizations l10n;
  final List<CategoryEntity> categories;
  final String? selectedId;
  final bool loading;
  final ValueChanged<String?> onCategoryChanged;
  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (categories.isEmpty)
            Text(
              l10n.noCategories,
              style: GoogleFonts.rajdhani(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: QuizGalaxyTokens.textMuted,
              ),
            )
          else ...<Widget>[
            Text(
              l10n.friendQuizSelectCategory,
              style: GoogleFonts.exo2(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: QuizGalaxyTokens.textMuted,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                color: QuizGalaxyTokens.glassFill,
                border: Border.all(color: QuizGalaxyTokens.glassBorder),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedId,
                  isExpanded: true,
                  dropdownColor: const Color(0xFF12064A),
                  style: GoogleFonts.exo2(color: QuizGalaxyTokens.textPrimary, fontWeight: FontWeight.w600),
                  items: categories
                      .map(
                        (CategoryEntity c) => DropdownMenuItem<String>(
                          value: c.id,
                          child: Text(c.title),
                        ),
                      )
                      .toList(),
                  onChanged: loading ? null : onCategoryChanged,
                ),
              ),
            ),
            const Spacer(),
            GalaxyPrimaryButton(
              label: loading ? l10n.friendQuizCreating : l10n.friendQuizStartPlay,
              onPressed: loading ? null : onCreate,
            ),
          ],
        ],
      ),
    );
  }
}

class _JoinTab extends StatelessWidget {
  const _JoinTab({
    required this.l10n,
    required this.controller,
    required this.loading,
    required this.onJoin,
  });

  final AppLocalizations l10n;
  final TextEditingController controller;
  final bool loading;
  final VoidCallback onJoin;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            l10n.friendQuizInviteCode,
            style: GoogleFonts.exo2(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: QuizGalaxyTokens.textMuted,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            textCapitalization: TextCapitalization.characters,
            style: GoogleFonts.exo2(
              fontWeight: FontWeight.w800,
              letterSpacing: 2,
              color: QuizGalaxyTokens.textPrimary,
            ),
            decoration: InputDecoration(
              hintText: l10n.friendQuizCodeHint,
              hintStyle: GoogleFonts.rajdhani(color: QuizGalaxyTokens.textMuted),
              filled: true,
              fillColor: QuizGalaxyTokens.glassFill,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                borderSide: const BorderSide(color: QuizGalaxyTokens.glassBorder),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                borderSide: const BorderSide(color: QuizGalaxyTokens.glassBorder),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                borderSide: BorderSide(color: QuizGalaxyTokens.cyan.withValues(alpha: 0.6), width: 1.5),
              ),
            ),
          ),
          const Spacer(),
          GalaxyPrimaryButton(
            label: loading ? l10n.friendQuizJoining : l10n.friendQuizJoinPlay,
            onPressed: loading ? null : () {
              HapticFeedback.mediumImpact();
              onJoin();
            },
          ),
        ],
      ),
    );
  }
}
