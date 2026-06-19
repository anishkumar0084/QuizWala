import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/config/study_goal.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/target_exam_options.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/widgets/galaxy_html_auth_widgets.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';

/// After onboarding: pick primary exam goal (stored locally until signup/API).
class StudyGoalScreen extends ConsumerStatefulWidget {
  const StudyGoalScreen({super.key});

  @override
  ConsumerState<StudyGoalScreen> createState() => _StudyGoalScreenState();
}

class _StudyGoalScreenState extends ConsumerState<StudyGoalScreen> {
  /// Default slug; UI copy is exam-agnostic—more goals can join [kTargetExamCodes].
  String _selected = 'neet';

  Future<void> _continue() async {
    await ref.read(localStorageProvider).setString(StorageKeys.pendingTargetExam, _selected);
    if (!mounted) return;
    context.go('/login');
  }

  Future<void> _skip() async {
    await ref.read(localStorageProvider).remove(StorageKeys.pendingTargetExam);
    if (!mounted) return;
    context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
    final List<StudyGoal> studyGoals = cfg.studyGoals;
    final Map<String, String> emojis = <String, String>{
      'neet': '🩺',
      'jee': '🚀',
      'ssc': '🏛️',
      'upsc': '📜',
      'placement': '💻',
      'general': '🌍',
    };
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppGradients.galaxyAtmosphere),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: IconButton(
                    onPressed: _skip,
                    icon: const Icon(Icons.close_rounded, color: Colors.white54),
                    tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.studyGoalTitle,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.exo2(
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                    height: 1.15,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.studyGoalSubtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.45,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
                const SizedBox(height: 22),
                Expanded(
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.22,
                    ),
                    itemCount: studyGoals.length,
                    itemBuilder: (BuildContext context, int i) {
                      final StudyGoal goal = studyGoals[i];
                      final String code = goal.slug;
                      final bool on = _selected == code;
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => setState(() => _selected = code),
                          borderRadius: BorderRadius.circular(16),
                          child: Ink(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: on
                                  ? QuizGalaxyTokens.purple.withValues(alpha: 0.18)
                                  : Colors.white.withValues(alpha: 0.05),
                              border: Border.all(
                                color: on ? QuizGalaxyTokens.cyan : Colors.white.withValues(alpha: 0.1),
                                width: on ? 2 : 1.2,
                              ),
                              boxShadow: on
                                  ? <BoxShadow>[
                                      BoxShadow(
                                        color: QuizGalaxyTokens.cyan.withValues(alpha: 0.25),
                                        blurRadius: 14,
                                      ),
                                    ]
                                  : null,
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: <Widget>[
                                Text(
                                  emojis[code] ?? '📖',
                                  style: const TextStyle(fontSize: 28),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  targetExamLabel(l10n, code, studyGoals),
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.exo2(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: GalaxyHtmlCtaButton(
                    label: l10n.studyGoalContinue,
                    onPressed: _continue,
                  ),
                ),
                TextButton(
                  onPressed: _skip,
                  child: Text(
                    l10n.skip,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white.withValues(alpha: 0.45),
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
