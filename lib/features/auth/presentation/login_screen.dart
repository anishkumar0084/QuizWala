import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/utils/validators.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/auth/auth_design_bypass.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/auth_notifier.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/state/auth_state.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/widgets/galaxy_html_auth_widgets.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (!kAuthDesignBypass) {
      final String e = _email.text.trim();
      final String p = _password.text;
      if (!Validators.isValidEmail(e)) {
        showGalaxySnackBar(context, AppLocalizations.of(context).validationEmail);
        return;
      }
      if (!Validators.isValidPassword(p)) {
        showGalaxySnackBar(context, AppLocalizations.of(context).validationPassword);
        return;
      }
    }
    ref.read(authNotifierProvider.notifier).login(_email.text.trim(), _password.text);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    ref.listen<AuthState>(authNotifierProvider, (AuthState? previous, AuthState next) {
      if (next is AuthAuthenticated) {
        context.go('/home');
      } else if (next is AuthError) {
        showGalaxySnackBar(context, next.message);
      }
    });
    final AuthState state = ref.watch(authNotifierProvider);
    final bool loading = state is AuthLoading;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppGradients.galaxyAtmosphere),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 16),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 390),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const SizedBox(height: 36),
                          _LoginLogo(),
                          const SizedBox(height: 16),
                          GalaxyHtmlBrandHeadline(
                            prefix: l10n.loginHtmlWelcomePrefix,
                            brand: l10n.loginHtmlBrand,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l10n.loginHtmlSubtitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.5,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                          const SizedBox(height: 32),
                          if (loading)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 48),
                              child: CircularProgressIndicator(color: Colors.white),
                            )
                          else ...<Widget>[
                            GalaxyHtmlGlassField(
                              controller: _email,
                              emoji: '📧',
                              hint: l10n.loginHtmlEmailHint,
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 12),
                            GalaxyHtmlGlassField(
                              controller: _password,
                              emoji: '🔒',
                              hint: l10n.loginHtmlPasswordHint,
                              obscure: true,
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => context.push('/forgot-password'),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.only(top: 4),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: Text(
                                  l10n.loginHtmlForgot,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF00E5FF),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            GalaxyHtmlCtaButton(
                              label: l10n.loginHtmlSignIn,
                              onPressed: _submit,
                            ),
                            GalaxyHtmlDividerRow(text: l10n.loginHtmlOrDivider),
                            const SizedBox(height: 6),
                            GalaxyHtmlSocialButton(
                              label: l10n.loginHtmlGoogle,
                              onPressed: () => ref.read(authNotifierProvider.notifier).signInWithGoogle(),
                            ),
                            const SizedBox(height: 16),
                            Text.rich(
                              textAlign: TextAlign.center,
                              TextSpan(
                                style: const TextStyle(fontSize: 12, color: Colors.white70),
                                children: <InlineSpan>[
                                  TextSpan(text: l10n.loginHtmlSignupPrompt),
                                  WidgetSpan(
                                    alignment: PlaceholderAlignment.baseline,
                                    baseline: TextBaseline.alphabetic,
                                    child: GestureDetector(
                                      onTap: () => context.push('/register'),
                                      child: Text(
                                        l10n.loginHtmlSignupLink,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFFB794F6),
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
              );
            },
          ),
        ),
      ),
    );
  }
}

class _LoginLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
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
      child: const Text('⚡', style: TextStyle(fontSize: 28)),
    );
  }
}
