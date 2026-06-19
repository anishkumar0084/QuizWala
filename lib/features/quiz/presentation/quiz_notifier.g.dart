// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(QuizNotifier)
final quizNotifierProvider = QuizNotifierFamily._();

final class QuizNotifierProvider
    extends $NotifierProvider<QuizNotifier, QuizState> {
  QuizNotifierProvider._({
    required QuizNotifierFamily super.from,
    required QuizLaunch super.argument,
  }) : super(
         retry: null,
         name: r'quizNotifierProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$quizNotifierHash();

  @override
  String toString() {
    return r'quizNotifierProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  QuizNotifier create() => QuizNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(QuizState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<QuizState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is QuizNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$quizNotifierHash() => r'5d545b37d3e434d772326baea2b93e84c1b90cc9';

final class QuizNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          QuizNotifier,
          QuizState,
          QuizState,
          QuizState,
          QuizLaunch
        > {
  QuizNotifierFamily._()
    : super(
        retry: null,
        name: r'quizNotifierProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  QuizNotifierProvider call(QuizLaunch launch) =>
      QuizNotifierProvider._(argument: launch, from: this);

  @override
  String toString() => r'quizNotifierProvider';
}

abstract class _$QuizNotifier extends $Notifier<QuizState> {
  late final _$args = ref.$arg as QuizLaunch;
  QuizLaunch get launch => _$args;

  QuizState build(QuizLaunch launch);
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<QuizState, QuizState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<QuizState, QuizState>,
              QuizState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(_$args));
  }
}
