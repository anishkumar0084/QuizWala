import 'dart:async' show unawaited;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:nebula_quiz_ai/core/audio/quiz_sound_effects.dart';
import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

final Provider<QuizSoundEffects> quizSoundEffectsProvider = Provider<QuizSoundEffects>((Ref ref) {
  final QuizSoundEffects effects = QuizSoundEffects(ref.watch(sharedPreferencesProvider));
  ref.onDispose(() {
    unawaited(effects.dispose());
  });
  return effects;
});
