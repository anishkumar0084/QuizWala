import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

/// Interactive high-converting Telegram Community Banner.
/// Drives user retention and daily active re-engagement through the official Telegram group.
/// Can be dismissed by the user or automatically hidden once joined.
class TelegramCommunityBanner extends ConsumerStatefulWidget {
  const TelegramCommunityBanner({
    super.key,
    this.dense = false,
  });

  /// When true, renders a more compact horizontal card suitable for result or settings pages.
  final bool dense;

  @override
  ConsumerState<TelegramCommunityBanner> createState() => _TelegramCommunityBannerState();
}

class _TelegramCommunityBannerState extends ConsumerState<TelegramCommunityBanner> {
  bool _dismissed = false;

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(sharedPreferencesProvider);
    _dismissed = prefs.getBool(StorageKeys.telegramBannerDismissed) ?? false;
  }

  Future<void> _handleJoin() async {
    HapticFeedback.mediumImpact();
    final prefs = ref.read(sharedPreferencesProvider);
    final cfg = ref.read(adRuntimeConfigProvider);
    await prefs.setBool(StorageKeys.telegramBannerDismissed, true);
    if (mounted) {
      setState(() => _dismissed = true);
    }

    final Uri url = Uri.parse(cfg.telegramUrl);
    try {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    } catch (_) {
      await launchUrl(url, mode: LaunchMode.platformDefault);
    }
  }

  Future<void> _handleDismiss() async {
    HapticFeedback.selectionClick();
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setBool(StorageKeys.telegramBannerDismissed, true);
    if (mounted) {
      setState(() => _dismissed = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cfg = ref.watch(adRuntimeConfigProvider);
    if (!cfg.telegramEnabled || (_dismissed && !widget.dense)) {
      return const SizedBox.shrink();
    }

    final bool isHindi = Localizations.localeOf(context).languageCode == 'hi';

    final String badge = isHindi ? 'ऑफिशियल कम्युनिटी' : 'OFFICIAL COMMUNITY';
    final String title = cfg.telegramTitle.trim().isNotEmpty
        ? cfg.telegramTitle.trim()
        : (isHindi
            ? 'टेलीग्राम कम्युनिटी से जुड़ें 🚀'
            : 'Join Telegram Community 🚀');
    final String subtitle = cfg.telegramSubtitle.trim().isNotEmpty
        ? cfg.telegramSubtitle.trim()
        : (isHindi
            ? 'डेली लाइव क्विज़, फ्री स्टडी नोट्स, एग्जाम अपडेट्स और विनर्स प्राइज़!'
            : 'Daily live quizzes, free study notes, exam updates & rewards!');
    final String ctaText = isHindi ? 'चैनल जॉइन करें' : 'Join Telegram';

    if (widget.dense) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingMd),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color(0xE60E2A47),
              Color(0xF2071322),
            ],
          ),
          border: Border.all(
            color: const Color(0xFF29B6F6).withValues(alpha: 0.45),
            width: 1.5,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0xFF0288D1).withValues(alpha: 0.25),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: InkWell(
          onTap: _handleJoin,
          borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
          child: Row(
            children: <Widget>[
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const LinearGradient(
                    colors: <Color>[Color(0xFF29B6F6), Color(0xFF0288D1)],
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: const Color(0xFF29B6F6).withValues(alpha: 0.4),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(Icons.send_rounded, color: Colors.white, size: 22),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      title,
                      style: GoogleFonts.exo2(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: QuizGalaxyTokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.rajdhani(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: QuizGalaxyTokens.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: const Color(0xFF0288D1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      ctaText,
                      style: GoogleFonts.exo2(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: AppDimensions.gutterGalaxy,
        vertical: AppDimensions.paddingSm,
      ),
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(QuizGalaxyTokens.radiusCard),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xF00D2B4D),
            Color(0xFA051224),
          ],
        ),
        border: Border.all(
          color: const Color(0xFF29B6F6).withValues(alpha: 0.5),
          width: 1.5,
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0xFF0288D1).withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: <Widget>[
          // Background decorative glow
          Positioned(
            right: -20,
            top: -20,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0288D1).withValues(alpha: 0.15),
              ),
            ),
          ),
          // Close / Dismiss button
          Positioned(
            top: -4,
            right: -4,
            child: IconButton(
              icon: const Icon(Icons.close_rounded, size: 18, color: Colors.white54),
              tooltip: isHindi ? 'हटाएं' : 'Dismiss',
              onPressed: _handleDismiss,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: <Color>[Color(0xFF29B6F6), Color(0xFF0288D1)],
                      ),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: const Color(0xFF29B6F6).withValues(alpha: 0.4),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.send_rounded, color: Colors.white, size: 22),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0288D1).withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                            border: Border.all(
                              color: const Color(0xFF29B6F6).withValues(alpha: 0.5),
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            badge,
                            style: GoogleFonts.rajdhani(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              color: const Color(0xFF81D4FA),
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          title,
                          style: GoogleFonts.exo2(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: QuizGalaxyTokens.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.only(right: 28),
                child: Text(
                  subtitle,
                  style: GoogleFonts.rajdhani(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                    color: QuizGalaxyTokens.textMuted,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _handleJoin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0288D1),
                    foregroundColor: Colors.white,
                    elevation: 4,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      const Icon(Icons.send_rounded, size: 16, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        ctaText,
                        style: GoogleFonts.exo2(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.05, end: 0, curve: Curves.easeOutCubic);
  }
}
