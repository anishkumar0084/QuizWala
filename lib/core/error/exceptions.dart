class ServerException implements Exception {
  ServerException(this.message, [this.code]);
  final String message;
  final String? code;
}

class NetworkException implements Exception {
  NetworkException(this.message, [this.code]);
  final String message;
  final String? code;
}

class CacheException implements Exception {
  CacheException(this.message, [this.code]);
  final String message;
  final String? code;
}

class AuthException implements Exception {
  AuthException(this.message, [this.code]);
  final String message;
  final String? code;
}
