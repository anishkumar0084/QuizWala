import 'package:firebase_app_check/firebase_app_check.dart';

/// Wraps the Firebase App Check API (which includes Play Integrity on Android).
///
/// **Setup required (one-time):**
/// 1. Configure Firebase App Check in the Firebase Console and link Play Integrity.
/// 2. On the backend, verify the App Check token via Firebase Admin SDK.
///
/// If any check fails, the backend MUST reject the request with HTTP 403.
class PlayIntegrityService {
  const PlayIntegrityService();

  /// Returns a signed App Check token to send to your backend.
  /// Returns `null` on any error so callers can decide whether to block or allow degraded access.
  Future<String?> requestToken() async {
    try {
      final token = await FirebaseAppCheck.instance.getToken();
      return token;
    } on Object {
      // Non-Play builds (e.g. CI, dev) → return null; backend must decide.
      return null;
    }
  }
}
