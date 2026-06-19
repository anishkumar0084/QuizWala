import 'dart:async' show Completer, unawaited;

import 'package:audioplayers/audioplayers.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Plays `assets/sounds/correct.mp3` / `wrong.mp3` when the user answers in quiz mode.
///
/// Each clip uses its own [AudioPlayer]. Sources are **primed once** with
/// [setSource] + [ReleaseMode.stop], then each play is only [stop] + [resume] —
/// same idea as [AudioPool], without [PlayerMode.lowLatency] (that combo stayed
/// silent on some devices). This cuts the per-tap prep delay you get from
/// calling [play] repeatedly (which always runs [setSource] again).
class QuizSoundEffects {
  QuizSoundEffects(this._prefs)
      : _correct = AudioPlayer(),
        _wrong = AudioPlayer() {
    unawaited(_primeClips());
  }

  final SharedPreferences _prefs;
  final AudioPlayer _correct;
  final AudioPlayer _wrong;

  final Completer<void> _primeDone = Completer<void>();
  bool _primed = false;

  bool get _enabled => _prefs.getBool(StorageKeys.quizSfxEnabled) ?? true;

  Future<void> _primeClips() async {
    try {
      await Future.wait<void>(<Future<void>>[
        _primeOne(_correct, 'sounds/correct.mp3'),
        _primeOne(_wrong, 'sounds/wrong.mp3'),
      ]);
      _primed = true;
    } on Object {
      _primed = false;
    } finally {
      if (!_primeDone.isCompleted) {
        _primeDone.complete();
      }
    }
  }

  static Future<void> _primeOne(AudioPlayer player, String assetPath) async {
    await player.setSource(AssetSource(assetPath));
    await player.setReleaseMode(ReleaseMode.stop);
  }

  Future<void> playCorrect() => _play(_correct, 'sounds/correct.mp3');

  Future<void> playWrong() => _play(_wrong, 'sounds/wrong.mp3');

  Future<void> _play(AudioPlayer player, String assetPath) async {
    if (!_enabled) {
      return;
    }
    await _primeDone.future;
    try {
      if (_primed) {
        await player.stop();
        await player.resume();
        return;
      }
      await player.stop();
      await player.play(AssetSource(assetPath));
    } on Object {
      try {
        await player.play(AssetSource(assetPath));
      } on Object {
        // Missing asset / audio failure — quiz continues.
      }
    }
  }

  Future<void> dispose() async {
    await Future.wait<void>(<Future<void>>[
      _correct.dispose(),
      _wrong.dispose(),
    ]);
  }
}
