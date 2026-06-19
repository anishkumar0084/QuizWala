import 'dart:async' show unawaited;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/utils/validators.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/auth/auth_design_bypass.dart';
import 'package:nebula_quiz_ai/core/config/study_goal.dart';
import 'package:nebula_quiz_ai/core/ads/ad_runtime_config.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/target_exam_options.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/widgets/galaxy_html_auth_widgets.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final TextEditingController _first = TextEditingController();
  final TextEditingController _last = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _mobile = TextEditingController();
  final TextEditingController _password = TextEditingController();
  final TextEditingController _confirm = TextEditingController();
  bool _terms = false;
  String _targetExam = kTargetExamCodes.first;
  bool _pendingExamPrimed = false;
  late final TapGestureRecognizer _termsTap;
  late final TapGestureRecognizer _privacyTap;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_pendingExamPrimed) {
      return;
    }
    _pendingExamPrimed = true;
    unawaited(_primeTargetExamFromStorage());
  }

  Future<void> _primeTargetExamFromStorage() async {
    final String? pending = await ref.read(localStorageProvider).getString(StorageKeys.pendingTargetExam);
    if (!mounted) {
      return;
    }
    final AdRuntimeConfig cfg = ref.read(adRuntimeConfigProvider);
    final List<StudyGoal> studyGoals = cfg.studyGoals;
    final List<String> codes = studyGoals.map((StudyGoal g) => g.slug).toList();
    if (pending != null && pending.isNotEmpty && codes.contains(pending)) {
      setState(() => _targetExam = pending);
    } else if (codes.isNotEmpty && !codes.contains(_targetExam)) {
      setState(() => _targetExam = codes.first);
    }
  }

  @override
  void initState() {
    super.initState();
    _termsTap = TapGestureRecognizer()
      ..onTap = () {
        if (mounted) {
          context.push('/home/terms');
        }
      };
    _privacyTap = TapGestureRecognizer()
      ..onTap = () {
        if (mounted) {
          context.push('/home/terms');
        }
      };
  }

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    _first.dispose();
    _last.dispose();
    _email.dispose();
    _mobile.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _submit() {
    final AppLocalizations l10n = AppLocalizations.of(context);
    if (!kAuthDesignBypass) {
      if (!Validators.isValidEmail(_email.text.trim())) {
        showGalaxySnackBar(context, l10n.validationEmail);
        return;
      }
      if (!Validators.isValidPassword(_password.text)) {
        showGalaxySnackBar(context, l10n.validationPassword);
        return;
      }
      if (_password.text != _confirm.text) {
        showGalaxySnackBar(context, l10n.validationPasswordMismatch);
        return;
      }
      if (!_terms) {
        showGalaxySnackBar(context, l10n.validationTermsRequired);
        return;
      }
    }
    unawaited(ref.read(localStorageProvider).setString(StorageKeys.userTargetExam, _targetExam));
    unawaited(ref.read(localStorageProvider).remove(StorageKeys.pendingTargetExam));
    final String combined = '${_first.text.trim()} ${_last.text.trim()}'.trim();
    ref.read(authNotifierProvider.notifier).register(
          combined.isEmpty ? 'Riya' : combined,
          _email.text.trim(),
          _password.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    ref.listen<AuthState>(authNotifierProvider, (AuthState? previous, AuthState next) {
      if (next is AuthAuthenticated) {
        context.go('/home');
      }
    });
    final AuthState state = ref.watch(authNotifierProvider);
    final bool loading = state is AuthLoading;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppGradients.galaxyAtmosphere),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 4, 8, 0),
                child: Row(
                  children: <Widget>[
                    IconButton(
                      onPressed: () => context.canPop() ? context.pop() : context.go('/login'),
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        l10n.registerHtmlTopTitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 390),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: <Widget>[
                          const SizedBox(height: 8),
                          _SignupLogo(),
                          const SizedBox(height: 14),
                          GalaxyHtmlJoinHeadline(
                            prefix: l10n.registerHtmlJoinPrefix,
                            brand: l10n.registerHtmlBrand,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            l10n.registerHtmlSub,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 28),
                          if (loading)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 40),
                              child: Center(child: CircularProgressIndicator(color: Colors.white)),
                            )
                          else ...<Widget>[
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Expanded(
                                  child: GalaxyHtmlGlassField(
                                    controller: _first,
                                    emoji: '👤',
                                    hint: l10n.registerHtmlFirstName,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: GalaxyHtmlGlassField(
                                    controller: _last,
                                    emoji: '👤',
                                    hint: l10n.registerHtmlLastName,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            GalaxyHtmlGlassField(
                              controller: _email,
                              emoji: '📧',
                              hint: l10n.loginHtmlEmailHint,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 12),
                            GalaxyHtmlGlassField(
                              controller: _mobile,
                              emoji: '📱',
                              hint: l10n.registerHtmlMobile,
                              keyboardType: TextInputType.phone,
                            ),
                            const SizedBox(height: 12),
                            GalaxyHtmlGlassField(
                              controller: _password,
                              emoji: '🔒',
                              hint: l10n.registerHtmlCreatePassword,
                              obscure: true,
                            ),
                            const SizedBox(height: 12),
                            GalaxyHtmlGlassField(
                              controller: _confirm,
                              emoji: '🔒',
                              hint: l10n.registerHtmlConfirmPassword,
                              obscure: true,
                            ),
                            const SizedBox(height: 12),
                            Builder(
                              builder: (BuildContext context) {
                                final AdRuntimeConfig cfg = ref.watch(adRuntimeConfigProvider);
                                final List<StudyGoal> studyGoals = cfg.studyGoals;
                                final String effectiveSelected = studyGoals.any((StudyGoal g) => g.slug == _targetExam)
                                    ? _targetExam
                                    : (studyGoals.isNotEmpty ? studyGoals.first.slug : 'general');
                                return GalaxyHtmlExamDropdown(
                                  value: effectiveSelected,
                                  hint: l10n.registerHtmlTargetExam,
                                  items: studyGoals
                                      .map(
                                        (StudyGoal c) => DropdownMenuItem<String>(
                                          value: c.slug,
                                          child: Text(targetExamLabel(l10n, c.slug, studyGoals)),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (String? v) {
                                    if (v != null) {
                                      setState(() => _targetExam = v);
                                    }
                                  },
                                );
                              },
                            ),
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                GestureDetector(
                                  onTap: () => setState(() => _terms = !_terms),
                                  child: Container(
                                    width: 22,
                                    height: 22,
                                    margin: const EdgeInsets.only(top: 2),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
                                      color: _terms ? QuizGalaxyTokens.purple.withValues(alpha: 0.5) : Colors.transparent,
                                    ),
                                    child: _terms ? const Icon(Icons.check, size: 16, color: Colors.white) : null,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text.rich(
                                      TextSpan(
                                        style: const TextStyle(
                                          fontSize: 12,
                                          height: 1.45,
                                          color: QuizGalaxyTokens.textMuted,
                                        ),
                                        children: <InlineSpan>[
                                          TextSpan(text: l10n.termsAgreePrefix),
                                          TextSpan(
                                            text: l10n.termsTos,
                                            style: const TextStyle(
                                              color: Color(0xFF00E5FF),
                                              fontWeight: FontWeight.w700,
                                            ),
                                            recognizer: _termsTap,
                                          ),
                                          TextSpan(text: l10n.termsMiddle),
                                          TextSpan(
                                            text: l10n.termsPrivacy,
                                            style: const TextStyle(
                                              color: Color(0xFF00E5FF),
                                              fontWeight: FontWeight.w700,
                                            ),
                                            recognizer: _privacyTap,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                            ),
                            const SizedBox(height: 16),
                            GalaxyHtmlCtaButton(
                              label: l10n.registerHtmlCreateAccount,
                              onPressed: _submit,
                            ),
                            GalaxyHtmlDividerRow(text: l10n.registerHtmlOrDivider),
                            const SizedBox(height: 6),
                            GalaxyHtmlSocialButton(
                              label: l10n.registerHtmlGoogle,
                              onPressed: () => ref.read(authNotifierProvider.notifier).signInWithGoogle(),
                            ),
                            const SizedBox(height: 12),
                            Text.rich(
                              textAlign: TextAlign.center,
                              TextSpan(
                                style: const TextStyle(fontSize: 12, color: Colors.white70),
                                children: <InlineSpan>[
                                  TextSpan(text: l10n.registerHtmlAlreadyPrefix),
                                  WidgetSpan(
                                    child: GestureDetector(
                                      onTap: () => context.go('/login'),
                                      child: Text(
                                        l10n.registerHtmlSignInLink,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF00E5FF),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SignupLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: AppGradients.ctaPurplePink,
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: QuizGalaxyTokens.purple.withValues(alpha: 0.4),
              blurRadius: 40,
              spreadRadius: 4,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: const Text('⚡', style: TextStyle(fontSize: 26)),
      ),
    );
  }
}
