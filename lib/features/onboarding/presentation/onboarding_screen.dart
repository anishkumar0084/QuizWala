import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';
import 'package:nebula_quiz_ai/core/storage/local_storage.dart';
import 'package:nebula_quiz_ai/features/auth/presentation/widgets/galaxy_html_auth_widgets.dart';
import 'package:nebula_quiz_ai/features/onboarding/presentation/widgets/onboarding_page_widget.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  Future<void> _goToLogin() async {
    final LocalStorage local = ref.read(localStorageProvider);
    await local.setBool(StorageKeys.hasSeenOnboarding, true);
    if (!mounted) return;
    context.go('/study-goal');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<OnboardingHtmlSlideData> slides = <OnboardingHtmlSlideData>[
      OnboardingHtmlSlideData(
        emoji: '🧠',
        titleLine1: l10n.onboardingHtml1Line1,
        titleAccent: l10n.onboardingHtml1Accent,
        body: l10n.onboardingHtml1Body,
      ),
      OnboardingHtmlSlideData(
        emoji: '⚔️',
        titleLine1: l10n.onboardingHtml2Line1,
        titleAccent: l10n.onboardingHtml2Accent,
        body: l10n.onboardingHtml2Body,
      ),
      OnboardingHtmlSlideData(
        emoji: '🏆',
        titleLine1: l10n.onboardingHtml3Line1,
        titleAccent: l10n.onboardingHtml3Accent,
        body: l10n.onboardingHtml3Body,
      ),
    ];
    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(gradient: AppGradients.galaxyAtmosphere),
        child: Stack(
          children: <Widget>[
            PageView.builder(
              controller: _controller,
              itemCount: slides.length,
              onPageChanged: (int i) => setState(() => _page = i),
              itemBuilder: (BuildContext context, int index) {
                return OnboardingHtmlSlidePage(data: slides[index], pageIndex: index);
              },
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: DecoratedBox(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: <Color>[
                      Color(0xF207021A),
                      Color(0x0007021A),
                    ],
                    stops: <double>[0.55, 1],
                  ),
                ),
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List<Widget>.generate(slides.length, (int i) {
                            final bool active = _page == i;
                            return AnimatedContainer(
                              duration: const Duration(milliseconds: 280),
                              curve: Curves.easeOutCubic,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              height: 8,
                              width: active ? 24 : 8,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: active ? AppGradients.ctaPurplePink : null,
                                color: active ? null : Colors.white.withValues(alpha: 0.2),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 16),
                        ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 340),
                          child: GalaxyHtmlCtaButton(
                            label: _page < slides.length - 1 ? l10n.onboardingContinue : l10n.onboardingLetsGo,
                            onPressed: () async {
                              if (_page < slides.length - 1) {
                                await _controller.nextPage(
                                  duration: const Duration(milliseconds: 400),
                                  curve: Curves.fastOutSlowIn,
                                );
                              } else {
                                await _goToLogin();
                              }
                            },
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: _goToLogin,
                          child: Text(
                            l10n.skip,
                            style: TextStyle(
                              fontSize: 12,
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
            ),
          ],
        ),
      ),
    );
  }
}
