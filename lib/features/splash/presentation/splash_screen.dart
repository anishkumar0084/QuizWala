import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/core/widgets/decor/galaxy_shell_background.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/storage/local_storage.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> with SingleTickerProviderStateMixin {
  static const Duration _docNavDelay = Duration(milliseconds: 3000);
  static const Duration _progressFill = Duration(milliseconds: 2200);

  late final AnimationController _progress = AnimationController(vsync: this, duration: _progressFill);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _progress.forward();
      _boot();
    });
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  Future<void> _boot() async {
    await Future<void>.delayed(_docNavDelay);
    if (!mounted) return;
    final LocalStorage local = ref.read(localStorageProvider);
    final bool seen = await local.getBool(StorageKeys.hasSeenOnboarding);
    if (!mounted) return;
    if (!seen) {
      context.go('/onboarding');
      return;
    }
    await ref.read(authNotifierProvider.notifier).checkAuthStatus();
    if (!mounted) return;
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Scaffold(
      body: GalaxyShellBackground(
        gradient: AppGradients.galaxyAtmosphere,
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                    Container(
                      width: 90,
                      height: 90,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: <Color>[QuizGalaxyTokens.purple, QuizGalaxyTokens.pink],
                        ),
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: QuizGalaxyTokens.purple.withValues(alpha: 0.55),
                            blurRadius: 40,
                            spreadRadius: 0,
                          ),
                          BoxShadow(
                            color: QuizGalaxyTokens.pink.withValues(alpha: 0.28),
                            blurRadius: 80,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.bolt_rounded,
                        size: 42,
                        color: QuizGalaxyTokens.textPrimary,
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .scale(
                          begin: const Offset(0.75, 0.75),
                          end: const Offset(1, 1),
                          curve: Curves.elasticOut,
                          duration: 900.ms,
                        ),
                    const SizedBox(height: AppDimensions.paddingLg),
                    Text(
                      l10n.appTitle,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            color: QuizGalaxyTokens.textPrimary,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                          ),
                    ).animate().fadeIn(delay: 120.ms, duration: 350.ms),
                    const SizedBox(height: AppDimensions.paddingSm),
                    Text(
                      l10n.splashTagline,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                    ).animate().fadeIn(delay: 220.ms, duration: 350.ms),
                    const SizedBox(height: AppDimensions.paddingXl + 8),
                    SizedBox(
                      width: 200,
                      child: AnimatedBuilder(
                        animation: _progress,
                        builder: (BuildContext context, Widget? child) {
                          return ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: _progress.value,
                              minHeight: 5,
                              backgroundColor: Colors.white.withValues(alpha: 0.12),
                              color: QuizGalaxyTokens.cyan,
                            ),
                          );
                        },
                      ),
                    ).animate().fadeIn(delay: 400.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
