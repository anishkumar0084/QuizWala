import 'package:flutter/material.dart';
import 'package:nebula_quiz_ai/app/theme/app_dimensions.dart';
import 'package:nebula_quiz_ai/app/theme/quiz_galaxy_tokens.dart';
import 'package:shimmer/shimmer.dart';

/// Galaxy-tinted skeleton while profile loads.
class ProfileShimmerLoading extends StatelessWidget {
  const ProfileShimmerLoading({super.key});

  static const Color _bone = Color(0x14FFFFFF);
  static const Color _boneHi = Color(0x28FFFFFF);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: _bone,
      highlightColor: _boneHi,
      child: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        children: <Widget>[
          _glassBox(height: 108, radius: QuizGalaxyTokens.radiusCard),
          const SizedBox(height: AppDimensions.paddingMd),
          _glassBox(height: 170, radius: QuizGalaxyTokens.radiusCard),
          const SizedBox(height: AppDimensions.paddingMd),
          _bar(height: 24, width: 150),
          const SizedBox(height: AppDimensions.paddingSm),
          _bar(height: 18),
          const SizedBox(height: AppDimensions.paddingXs),
          _bar(height: 18, width: 240),
          const SizedBox(height: AppDimensions.paddingSm),
          _glassBox(height: 74, radius: AppDimensions.radiusMd),
          const SizedBox(height: AppDimensions.paddingMd),
          _glassBox(height: 92, radius: QuizGalaxyTokens.radiusCard),
          const SizedBox(height: AppDimensions.paddingSm),
          _glassBox(height: 190, radius: QuizGalaxyTokens.radiusCard),
        ],
      ),
    );
  }

  static Widget _bar({required double height, double? width}) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: _bone,
        borderRadius: BorderRadius.circular(6),
      ),
    );
  }

  static Widget _glassBox({required double height, required double radius, double? width}) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      decoration: BoxDecoration(
        color: QuizGalaxyTokens.glassFill,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: QuizGalaxyTokens.glassBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _bar(height: 12, width: 120),
            const SizedBox(height: 10),
            _bar(height: 8),
            const Spacer(),
            _bar(height: 10, width: 80),
          ],
        ),
      ),
    );
  }
}
