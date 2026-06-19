import 'package:google_sign_in/google_sign_in.dart';

/// Wraps the Google Sign-In flow for OAuth authentication.
///
/// **Setup required:**
/// 1. Add `google-services.json` to `android/app/` (Firebase Console → Project settings).
/// 2. In Firebase Console → Authentication → Sign-in method → Enable Google.
/// 3. Replace [_webClientId] with your OAuth 2.0 Web Client ID from
///    https://console.cloud.google.com → APIs & Services → Credentials.
///
/// **Flow:**
/// User taps "Continue with Google" → [signIn] returns [GoogleAuthResult] →
/// send [idToken] to your backend `POST /auth/google` → backend exchanges
/// with Google, creates/fetches user, returns JWT.
class GoogleAuthService {
  GoogleAuthService()
    : _googleSignIn = GoogleSignIn(
        scopes: <String>['email', 'profile'],
        // TODO: replace with your actual Web Client ID
        serverClientId: _webClientId,
      );

  static const String _webClientId =
      '297306013345-l619hcfjikssdifrpba3g7l1kvepj36l.apps.googleusercontent.com'; // TODO: replace

  final GoogleSignIn _googleSignIn;

  /// Starts the Google OAuth sign-in flow.
  /// Returns [GoogleAuthResult] with the idToken to send to your backend.
  /// Returns `null` if the user cancels or an error occurs.
  Future<GoogleAuthResult?> signIn() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account == null) return null; // user cancelled

      final GoogleSignInAuthentication auth = await account.authentication;
      final String? idToken = auth.idToken;
      if (idToken == null || idToken.isEmpty) return null;

      return GoogleAuthResult(
        idToken: idToken,
        email: account.email,
        displayName: account.displayName ?? '',
      );
    } on Object {
      return null;
    }
  }

  /// Signs out from Google silently (clears cached account).
  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } on Object {
      // best-effort
    }
  }
}

/// Result from a successful Google Sign-In.
class GoogleAuthResult {
  const GoogleAuthResult({
    required this.idToken,
    required this.email,
    required this.displayName,
  });

  /// Send this to POST /auth/google on your backend.
  final String idToken;
  final String email;
  final String displayName;
}
