import 'dart:io' show Platform;

import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;

/// Compares dotted semver strings (`1.2.3`). Non-numeric segments are treated as zero.
bool isAppVersionBelowMinimum({
  required String currentVersion,
  required String minVersion,
}) {
  final String min = minVersion.trim();
  if (min.isEmpty) {
    return false;
  }
  final List<int> minParts = _parseVersion(min);
  final List<int> curParts = _parseVersion(currentVersion.trim());
  final int len = minParts.length > curParts.length ? minParts.length : curParts.length;
  for (int i = 0; i < len; i++) {
    final int m = i < minParts.length ? minParts[i] : 0;
    final int c = i < curParts.length ? curParts[i] : 0;
    if (c < m) {
      return true;
    }
    if (c > m) {
      return false;
    }
  }
  return false;
}

String minVersionForPlatform({
  required String android,
  required String ios,
}) {
  if (kIsWeb) {
    return '';
  }
  if (defaultTargetPlatform == TargetPlatform.iOS) {
    return ios;
  }
  if (defaultTargetPlatform == TargetPlatform.android) {
    return android;
  }
  if (!kIsWeb && Platform.isIOS) {
    return ios;
  }
  return android;
}

List<int> _parseVersion(String raw) {
  return raw
      .split('.')
      .map((String part) {
        final String digits = part.replaceAll(RegExp(r'[^0-9].*$'), '');
        return int.tryParse(digits) ?? 0;
      })
      .toList();
}
