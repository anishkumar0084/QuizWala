import 'package:flutter_test/flutter_test.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';

/// Guards paths used by [ErrorInterceptor] for auth-flow detection (401 handling).
void main() {
  test('auth-related API paths are stable', () {
    expect(ApiConstants.login, '/auth/login');
    expect(ApiConstants.register, '/auth/register');
    expect(ApiConstants.authRefreshToken, '/auth/refresh-token');
    expect(ApiConstants.authLogout, '/auth/logout');
    expect(ApiConstants.profile, '/profile/me');
  });
}
