import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/widgets/common/galaxy_snackbar.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/widgets/galaxy_html_auth_widgets.dart';

/// Multi-step forgot-password flow, fully wired to the backend API.
///
/// Step 0 → POST /auth/forgot-password   (sends OTP)
/// Step 1 → POST /auth/verify-otp        (verifies OTP)
/// Step 2 → POST /auth/reset-password    (resets password)
/// Step 3 → Success screen
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  int _step = 0;
  bool _loading = false;
  String? _errorMsg;

  final TextEditingController _email = TextEditingController();
  final TextEditingController _otp = TextEditingController();
  final TextEditingController _pass = TextEditingController();
  final TextEditingController _pass2 = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _otp.dispose();
    _pass.dispose();
    _pass2.dispose();
    super.dispose();
  }

  // ── Step handlers ─────────────────────────────────────────────────────────

  Future<void> _sendOtp() async {
    final email = _email.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      _setError('Please enter a valid email address.');
      return;
    }
    _setLoading(true);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.sendForgotPasswordOtp(email);
    _setLoading(false);
    result.fold(
      (failure) => _setError(failure.message),
      (_) {
        _clearError();
        setState(() => _step = 1);
      },
    );
  }

  Future<void> _verifyOtp() async {
    final otp = _otp.text.trim();
    if (otp.length < 4) {
      _setError('Please enter the 4-digit OTP sent to your email.');
      return;
    }
    _setLoading(true);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.verifyForgotPasswordOtp(_email.text.trim(), otp);
    _setLoading(false);
    result.fold(
      (failure) => _setError(failure.message),
      (_) {
        _clearError();
        setState(() => _step = 2);
      },
    );
  }

  Future<void> _resetPassword() async {
    final pass = _pass.text;
    final confirm = _pass2.text;
    if (pass.length < 6) {
      _setError('Password must be at least 6 characters.');
      return;
    }
    if (pass != confirm) {
      _setError('Passwords do not match.');
      return;
    }
    _setLoading(true);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.resetPassword(
      _email.text.trim(),
      _otp.text.trim(),
      pass,
    );
    _setLoading(false);
    result.fold(
      (failure) => _setError(failure.message),
      (_) {
        _clearError();
        setState(() => _step = 3);
      },
    );
  }

  Future<void> _resendOtp() async {
    _otp.clear();
    _setLoading(true);
    final repo = ref.read(authRepositoryProvider);
    final result = await repo.sendForgotPasswordOtp(_email.text.trim());
    _setLoading(false);
    result.fold(
      (failure) => _setError(failure.message),
      (_) {
        if (mounted) {
          showGalaxySnackBar(context, 'OTP resent — check your inbox 📬');
        }
      },
    );
  }

  // ── State helpers ─────────────────────────────────────────────────────────

  void _setLoading(bool v) {
    if (mounted) setState(() => _loading = v);
  }

  void _setError(String msg) {
    if (mounted) setState(() => _errorMsg = msg);
  }

  void _clearError() {
    if (mounted) setState(() => _errorMsg = null);
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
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
                      onPressed: _loading
                          ? null
                          : () {
                              if (_step > 0 && _step < 3) {
                                setState(() {
                                  _step -= 1;
                                  _errorMsg = null;
                                });
                              } else {
                                context.pop();
                              }
                            },
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    ),
                    Expanded(
                      child: Text(
                        l10n.forgotHtmlTitle,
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
                  padding: const EdgeInsets.fromLTRB(22, 16, 22, 28),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 360),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 280),
                        child: _stepBody(context, l10n),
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

  Widget _stepBody(BuildContext context, AppLocalizations l10n) {
    switch (_step) {
      // ── Step 0: Enter email ───────────────────────────────────────────────
      case 0:
        return _StepColumn(
          key: const ValueKey<int>(0),
          icon: '📧',
          title: l10n.forgotHtmlStep1Title,
          subtitle: l10n.forgotHtmlStep1Sub,
          errorMsg: _errorMsg,
          loading: _loading,
          children: <Widget>[
            GalaxyHtmlGlassField(
              controller: _email,
              emoji: '📧',
              hint: l10n.loginHtmlEmailHint,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 20),
            GalaxyHtmlCtaButton(
              label: l10n.forgotHtmlSendOtp,
              onPressed: _loading ? null : _sendOtp,
            ),
          ],
        );

      // ── Step 1: Enter OTP ─────────────────────────────────────────────────
      case 1:
        return _StepColumn(
          key: const ValueKey<int>(1),
          icon: '🔐',
          title: l10n.forgotHtmlStep2Title,
          subtitle: l10n.forgotHtmlStep2Sub,
          errorMsg: _errorMsg,
          loading: _loading,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: TextField(
                  controller: _otp,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  maxLength: 6,
                  inputFormatters: <TextInputFormatter>[FilteringTextInputFormatter.digitsOnly],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 12,
                  ),
                  cursorColor: QuizGalaxyTokens.cyan,
                  decoration: InputDecoration(
                    counterText: '',
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.12),
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15), width: 1.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: QuizGalaxyTokens.cyan, width: 1.5),
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.15), width: 1.0),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                style: const TextStyle(fontSize: 12, color: QuizGalaxyTokens.textMuted),
                children: <InlineSpan>[
                  TextSpan(text: l10n.forgotHtmlResendPrefix),
                  WidgetSpan(
                    child: GestureDetector(
                      onTap: _loading ? null : _resendOtp,
                      child: Text(
                        l10n.forgotHtmlResendLink,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: QuizGalaxyTokens.cyan,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            GalaxyHtmlCtaButton(
              label: l10n.forgotHtmlVerifyOtp,
              onPressed: _loading ? null : _verifyOtp,
            ),
          ],
        );

      // ── Step 2: New password ──────────────────────────────────────────────
      case 2:
        return _StepColumn(
          key: const ValueKey<int>(2),
          icon: '🔑',
          title: l10n.forgotHtmlStep3Title,
          subtitle: l10n.forgotHtmlStep3Sub,
          errorMsg: _errorMsg,
          loading: _loading,
          children: <Widget>[
            GalaxyHtmlGlassField(
              controller: _pass,
              emoji: '🔒',
              hint: l10n.registerHtmlCreatePassword,
              obscure: true,
            ),
            const SizedBox(height: 12),
            GalaxyHtmlGlassField(
              controller: _pass2,
              emoji: '🔒',
              hint: l10n.registerHtmlConfirmPassword,
              obscure: true,
            ),
            const SizedBox(height: 20),
            GalaxyHtmlCtaButton(
              label: l10n.forgotHtmlResetPassword,
              onPressed: _loading ? null : _resetPassword,
            ),
          ],
        );

      // ── Step 3: Success ───────────────────────────────────────────────────
      default:
        return _StepColumn(
          key: const ValueKey<int>(3),
          icon: '✅',
          title: l10n.forgotHtmlSuccessTitle,
          subtitle: l10n.forgotHtmlSuccessSub,
          errorMsg: null,
          loading: false,
          children: <Widget>[
            GalaxyHtmlCtaButton(
              label: l10n.forgotHtmlBackToLogin,
              onPressed: () => context.go('/login'),
            ),
          ],
        );
    }
  }
}

// ── Step layout widget ────────────────────────────────────────────────────────

class _StepColumn extends StatelessWidget {
  const _StepColumn({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.children,
    required this.loading,
    this.errorMsg,
  });

  final String icon;
  final String title;
  final String subtitle;
  final List<Widget> children;
  final bool loading;
  final String? errorMsg;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Center(
          child: Container(
            width: 72,
            height: 72,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.08),
              border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
            ),
            alignment: Alignment.center,
            child: Text(icon, style: const TextStyle(fontSize: 32)),
          ),
        ),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            height: 1.6,
            color: QuizGalaxyTokens.textMuted,
          ),
        ),
        const SizedBox(height: 22),
        if (loading)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Center(child: CircularProgressIndicator(color: Colors.white)),
          )
        else ...<Widget>[
          ...children,
          if (errorMsg != null) ...<Widget>[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: Colors.red.withValues(alpha: 0.12),
                border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
              ),
              child: Text(
                errorMsg!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red, fontSize: 12, height: 1.4),
              ),
            ),
          ],
        ],
      ],
    );
  }
}
