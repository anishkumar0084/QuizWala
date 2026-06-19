import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:shimmer/shimmer.dart';

/// Skeleton that mirrors **QuizGalaxy** home while loading (glass bars + grid).
class HomeShimmerLoading extends StatelessWidget {
  const HomeShimmerLoading({super.key});

  static const Color _bone = Color(0x14FFFFFF);
  static const Color _boneHi = Color(0x28FFFFFF);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: _bone,
        highlightColor: _boneHi,
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final int crossAxisCount = constraints.maxWidth >= 720 ? 3 : 2;
            final double childAspectRatio = constraints.maxWidth >= 720 ? 0.95 : 0.92;
            final double top = MediaQuery.paddingOf(context).top;
            return ListView(
              padding: EdgeInsets.fromLTRB(
                AppDimensions.gutterGalaxy,
                top + 8,
                AppDimensions.gutterGalaxy,
                AppDimensions.paddingLg + 72,
              ),
              children: <Widget>[
                _headerSkeleton(),
                const SizedBox(height: 12),
                _glassCard(height: 108, child: _streakSkeleton()),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(child: _glassCard(height: 118, child: const SizedBox.expand())),
                    const SizedBox(width: 12),
                    Expanded(child: _glassCard(height: 118, child: const SizedBox.expand())),
                  ],
                ),
                const SizedBox(height: 12),
                _glassCard(height: 188, child: _challengeSkeleton()),
                const SizedBox(height: 16),
                _labelSkeleton(width: 140),
                const SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    mainAxisSpacing: AppDimensions.paddingMd,
                    crossAxisSpacing: AppDimensions.paddingMd,
                    childAspectRatio: childAspectRatio,
                  ),
                  itemCount: crossAxisCount * 2,
                  itemBuilder: (_, __) => _glassTile(radius: AppDimensions.radiusXl),
                ),
              ],
            );
          },
        ),
    );
  }

  static Widget _headerSkeleton() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _bone,
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _bar(height: 14, width: double.infinity),
              const SizedBox(height: 8),
              _bar(height: 6, width: double.infinity),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Column(
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _bone,
                border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              height: 26,
              width: 72,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: _bone,
              ),
            ),
          ],
        ),
      ],
    );
  }

  static Widget _streakSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: _bar(height: 12, width: 120)),
              _bar(height: 22, width: 64),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List<Widget>.generate(
              7,
              (_) => Column(
                children: <Widget>[
                  _bar(height: 8, width: 22),
                  const SizedBox(height: 6),
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: _bone),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _challengeSkeleton() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    _bar(height: 14, width: 160),
                    const SizedBox(height: 6),
                    _bar(height: 10, width: 220),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 64,
                height: 48,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: _bone,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: <Widget>[
              _chipSkeleton(72),
              _chipSkeleton(88),
              _chipSkeleton(96),
            ],
          ),
          const SizedBox(height: 14),
          _bar(height: 44, width: double.infinity, radius: 40),
        ],
      ),
    );
  }

  static Widget _chipSkeleton(double w) {
    return Container(
      width: w,
      height: 26,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: _bone,
      ),
    );
  }

  static Widget _labelSkeleton({required double width}) {
    return _bar(height: 10, width: width, radius: 4);
  }

  static Widget _bar({
    required double height,
    required double width,
    double radius = 6,
  }) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: _bone,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }

  static Widget _glassCard({
    required double height,
    required Widget child,
    double borderRadius = QuizGalaxyTokens.radiusCard,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: QuizGalaxyTokens.glassFill,
          borderRadius: BorderRadius.circular(borderRadius),
          border: Border.all(color: QuizGalaxyTokens.glassBorder),
        ),
        child: child,
      ),
    );
  }

  /// Fills grid cell (no fixed height).
  static Widget _glassTile({required double radius}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: QuizGalaxyTokens.glassFill,
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: QuizGalaxyTokens.glassBorder),
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}
