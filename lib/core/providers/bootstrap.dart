import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nebula_quiz_ai/core/providers/dependency_providers.dart';

/// Loads [SharedPreferences] and returns a [ProviderContainer] with all overrides applied.
Future<ProviderContainer> bootstrapRiverpodContainer() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  return ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
    ],
  );
}
