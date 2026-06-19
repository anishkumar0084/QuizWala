import 'dart:convert';

/// Client-side JWT [exp] check (no signature verify). Used to avoid showing
/// "logged in" while API returns 401 on protected routes (e.g. daily challenge).
bool isAccessTokenExpiredOrInvalid(String token) {
  final String t = token.trim();
  if (t.isEmpty) {
    return true;
  }
  // Dev/offline placeholders from [AuthRemoteDataSourceImpl] — not valid API JWTs.
  if (t == 'offline-demo-token' || t == 'token') {
    return true;
  }
  final List<String> parts = t.split('.');
  if (parts.length != 3) {
    return true;
  }
  try {
    final String payload = parts[1];
    var normalized = payload.replaceAll('-', '+').replaceAll('_', '/');
    while (normalized.length % 4 != 0) {
      normalized += '=';
    }
    final Map<String, dynamic> map =
        jsonDecode(utf8.decode(base64.decode(normalized))) as Map<String, dynamic>;
    final Object? exp = map['exp'];
    if (exp is! num) {
      return false;
    }
    final int nowSec = DateTime.now().millisecondsSinceEpoch ~/ 1000;
    return nowSec >= exp;
  } on Object {
    return true;
  }
}
