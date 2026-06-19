import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/app_gradients.dart';

/// Purple gradient header + elevated card body for login / register / gate screens.
class BrandedAuthLayout extends StatelessWidget {
  const BrandedAuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.onClose,
    this.headerIcon = Icons.quiz_rounded,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final VoidCallback? onClose;
  final IconData headerIcon;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(AppDimensions.radiusXl),
            ),
            child: DecoratedBox(
              decoration: const BoxDecoration(gradient: AppGradients.heroMesh),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.paddingMd,
                    AppDimensions.paddingXs,
                    AppDimensions.paddingMd,
                    AppDimensions.paddingLg + 4,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          const Spacer(),
                          if (onClose != null)
                            IconButton(
                              onPressed: onClose,
                              icon: const Icon(Icons.close_rounded, color: Colors.white),
                              style: IconButton.styleFrom(
                                backgroundColor: Colors.white.withValues(alpha: 0.18),
                              ),
                            ),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            padding: const EdgeInsets.all(AppDimensions.paddingSm + 2),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.22),
                              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                            ),
                            child: Icon(headerIcon, color: Colors.white, size: AppDimensions.iconLg),
                          ),
                          const SizedBox(width: AppDimensions.paddingMd),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  title,
                                  style: theme.textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    height: 1.15,
                                  ),
                                ),
                                const SizedBox(height: AppDimensions.paddingXs),
                                Text(
                                  subtitle,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: Colors.white.withValues(alpha: 0.88),
                                    height: 1.35,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -10),
              child: Material(
                elevation: 6,
                shadowColor: Colors.black.withValues(alpha: 0.12),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(AppDimensions.radiusXl),
                ),
                color: theme.cardColor,
                clipBehavior: Clip.antiAlias,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppDimensions.paddingLg,
                    AppDimensions.paddingLg,
                    AppDimensions.paddingLg,
                    AppDimensions.paddingMd,
                  ),
                  child: child,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
