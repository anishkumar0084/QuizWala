/// FCM topic names (Firebase Console → Messaging → target by topic).
/// Use only characters: `a-zA-Z0-9-_.~%`.
class FcmTopics {
  FcmTopics._();

  /// Default broadcast topic for promos, re-engagement, and server-driven pushes.
  static const String general = 'nebulaquiz_general';
}
