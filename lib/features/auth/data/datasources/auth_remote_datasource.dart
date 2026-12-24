import 'package:dio/dio.dart';
import 'package:nebula_quiz_ai/core/constants/api_constants.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/network/api_client.dart';
import 'package:nebula_quiz_ai/features/auth/data/models/user_model.dart';

class AuthRemoteResult {
  const AuthRemoteResult({required this.user, required this.token, this.refreshToken});

  final UserModel user;
  final String token;
  final String? refreshToken;
}

abstract class AuthRemoteDataSource {
  Future<AuthRemoteResult> login({required String email, required String password});
  Future<AuthRemoteResult> register({
    required String name,
    required String email,
    required String password,
    String? targetExam,
  });

  /// Best-effort server revoke; uses [accessToken] in headers (not secure storage).
  /// Safe to call with [unawaited] while clearing local credentials.
  Future<void> logoutRevokeOnServer({
    required String accessToken,
    String? refreshToken,
  });

  // ── Social auth ──────────────────────────────────────────────────────────
  /// POST { idToken } → backend verifies with Google, returns JWT.
  Future<AuthRemoteResult> googleSignIn({required String idToken, String? targetExam});

  // ── Forgot-password flow ────────────────────────────────────────────────
  /// Step 1: POST { email } → backend sends OTP to email inbox.
  Future<void> sendForgotPasswordOtp({required String email});

  /// Step 2: POST { email, otp } → validates the OTP.
  Future<void> verifyForgotPasswordOtp({required String email, required String otp});

  /// Step 3: POST { email, otp, newPassword } → resets the password.
  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._apiClient);

  final ApiClient _apiClient;

  AuthRemoteResult _parseResponse(Map<String, dynamic> data, String fallbackEmail) {
    final userJson = data['user'] as Map<String, dynamic>? ?? data;
    final token = data['accessToken'] as String? ?? data['token'] as String? ?? 'token';
    final String? refresh = data['refreshToken'] as String?;
    final user = UserModel.fromJson(userJson);
    return AuthRemoteResult(user: user, token: token, refreshToken: refresh);
  }

  // ── Login / Register ──────────────────────────────────────────────────────

  @override
  Future<AuthRemoteResult> login({required String email, required String password}) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.login,
        data: <String, dynamic>{'email': email, 'password': password},
      );
      final data = res.data;
      if (data is Map<String, dynamic>) {
        return _parseResponse(data, email);
      }
      throw ServerException('Invalid response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Login failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<AuthRemoteResult> register({
    required String name,
    required String email,
    required String password,
    String? targetExam,
  }) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.register,
        data: <String, dynamic>{
          'name': name,
          'email': email,
          'password': password,
          if (targetExam != null && targetExam.isNotEmpty) 'targetExam': targetExam,
        },
      );
      final data = res.data;
      if (data is Map<String, dynamic>) {
        return _parseResponse(data, email);
      }
      throw ServerException('Invalid response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Registration failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────────

  static const Duration _logoutHttpTimeout = Duration(seconds: 5);

  @override
  Future<void> logoutRevokeOnServer({
    required String accessToken,
    String? refreshToken,
  }) async {
    final Map<String, dynamic> body = <String, dynamic>{};
    if (refreshToken != null && refreshToken.isNotEmpty) {
      body['refreshToken'] = refreshToken;
    }
    final Dio dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: _logoutHttpTimeout,
        receiveTimeout: _logoutHttpTimeout,
        sendTimeout: _logoutHttpTimeout,
        headers: <String, dynamic>{
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $accessToken',
        },
      ),
    );
    try {
      await dio.post<dynamic>(ApiConstants.authLogout, data: body);
    } on Object {
      // Offline / timeout — local session already cleared by caller
    }
  }

  // ── Social auth ───────────────────────────────────────────────────────────

  @override
  Future<AuthRemoteResult> googleSignIn({required String idToken, String? targetExam}) async {
    try {
      final Response<dynamic> res = await _apiClient.post<dynamic>(
        ApiConstants.authGoogle,
        data: <String, dynamic>{
          'idToken': idToken,
          if (targetExam != null && targetExam.isNotEmpty) 'targetExam': targetExam,
        },
      );
      final data = res.data;
      if (data is Map<String, dynamic>) {
        return _parseResponse(data, '');
      }
      throw ServerException('Invalid response');
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Google sign-in failed',
        e.response?.statusCode?.toString(),
      );
    }
  }

  // ── Forgot-password flow ──────────────────────────────────────────────────

  @override
  Future<void> sendForgotPasswordOtp({required String email}) async {
    try {
      await _apiClient.post<dynamic>(
        ApiConstants.authForgotPassword,
        data: <String, dynamic>{'email': email},
      );
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Failed to send OTP. Check your email address.',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<void> verifyForgotPasswordOtp({
    required String email,
    required String otp,
  }) async {
    try {
      await _apiClient.post<dynamic>(
        ApiConstants.authVerifyOtp,
        data: <String, dynamic>{'email': email, 'otp': otp},
      );
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Invalid or expired OTP.',
        e.response?.statusCode?.toString(),
      );
    }
  }

  @override
  Future<void> resetPassword({
    required String email,
    required String otp,
    required String newPassword,
  }) async {
    try {
      await _apiClient.post<dynamic>(
        ApiConstants.authResetPassword,
        data: <String, dynamic>{
          'email': email,
          'otp': otp,
          'newPassword': newPassword,
        },
      );
    } on DioException catch (e) {
      throw ServerException(
        _extractMessage(e) ?? 'Password reset failed. Please try again.',
        e.response?.statusCode?.toString(),
      );
    }
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  /// Extracts a human-readable message from a DioException, preferring the
  /// server's own error body before falling back to the Dio message.
  String? _extractMessage(DioException e) {
    final body = e.response?.data;
    if (body is Map<String, dynamic>) {
      final msg = body['message'] ?? body['error'];
      if (msg is String && msg.isNotEmpty) return msg;
    }
    return e.message;
  }
}
