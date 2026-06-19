import 'dart:math';

/// Server accepts 8+ alphanumeric / `_` / `-` chars (see backend `normalizeIdempotencyKey`).
String generateQuizSubmitIdempotencyKey() {
  final int ts = DateTime.now().microsecondsSinceEpoch;
  final int r = Random().nextInt(0x7fffffff);
  return 'qw_${ts}_$r';
}
