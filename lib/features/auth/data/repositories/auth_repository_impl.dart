import 'dart:async' show unawaited;

import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/auth/access_token_utils.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/core/network/token_refresh_service.dart';
import 'package:nebula_quiz_ai/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:nebula_quiz_ai/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/auth/data/models/user_model.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nebula_quiz_ai/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._remote, this._local, this._tokenRefresh);

  static const Duration _logoutRefreshBudget = Duration(seconds: 5);

  final AuthRemoteDataSource _remote;
  final AuthLocalDataSource _local;
  final TokenRefreshService _tokenRefresh;

  // ── Login ─────────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _remote.login(email: email, password: password);
      await _local.cacheToken(result.token);
      if (result.refreshToken != null && result.refreshToken!.isNotEmpty) {
        await _local.cacheRefreshToken(result.refreshToken!);
      } else {
        await _local.removeRefreshToken();
      }
      await _local.cacheUser(result.user);
      return Right<Failure, UserEntity>(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  // ── Register ──────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
    String? targetExam,
  }) async {
    try {
      final result = await _remote.register(name: name, email: email, password: password, targetExam: targetExam);
      await _local.cacheToken(result.token);
      if (result.refreshToken != null && result.refreshToken!.isNotEmpty) {
        await _local.cacheRefreshToken(result.refreshToken!);
      } else {
        await _local.removeRefreshToken();
      }
      await _local.cacheUser(result.user);
      return Right<Failure, UserEntity>(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  // ── Logout ────────────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, Unit>> logout() async {
    try {
      await _scheduleServerRevokeThenClearLocal();
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  /// Starts best-effort server revoke (snapshotted tokens, short HTTP timeout), then clears local storage immediately.
  Future<void> _scheduleServerRevokeThenClearLocal() async {
    final String? refresh = await _local.getRefreshToken();
    String? access = await _local.getToken();
    if (access != null &&
        access.isNotEmpty &&
        access != 'offline-demo-token' &&
        access != 'token' &&
        isAccessTokenExpiredOrInvalid(access) &&
        refresh != null &&
        refresh.isNotEmpty) {
      final bool ok = await _tokenRefresh.refreshAccessToken().timeout(
        _logoutRefreshBudget,
        onTimeout: () => false,
      );
      if (ok) {
        access = await _local.getToken();
      }
    }
    if (access != null &&
        access.isNotEmpty &&
        access != 'offline-demo-token' &&
        access != 'token' &&
        !isAccessTokenExpiredOrInvalid(access)) {
      unawaited(
        _remote.logoutRevokeOnServer(accessToken: access, refreshToken: refresh),
      );
    }
    await _local.clearToken();
    await _local.clearUser();
  }

  // ── Current user ──────────────────────────────────────────────────────────

  @override
  Future<Either<Failure, UserEntity?>> currentUser() async {
    try {
      String? token = await _local.getToken();
      if (token == null || token.isEmpty) {
        return const Right(null);
      }
      if (isAccessTokenExpiredOrInvalid(token)) {
        final String? rt = await _local.getRefreshToken();
        if (rt == null || rt.isEmpty) {
          await _local.clearToken();
          await _local.clearUser();
          return const Right(null);
        }
        final TokenRefreshStatus status = await _tokenRefresh.refreshWithStatus();
        if (status == TokenRefreshStatus.invalidToken) {
          await _local.clearToken();
          await _local.clearUser();
          return const Right(null);
        } else if (status == TokenRefreshStatus.networkError) {
          final user = await _local.getCachedUser();
          return Right(user);
        }
        token = await _local.getToken();
        if (token == null || isAccessTokenExpiredOrInvalid(token)) {
          await _local.clearToken();
          await _local.clearUser();
          return const Right(null);
        }
      }
      final user = await _local.getCachedUser();
      return Right(user);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  // ── Update cached display name ────────────────────────────────────────────

  @override
  Future<Either<Failure, UserEntity>> updateCachedUserStats({
    required int totalScore,
    required int streak,
  }) async {
    try {
      final UserModel? cached = await _local.getCachedUser();
      if (cached == null) {
        return const Left(CacheFailure(message: 'No cached user'));
      }
      final UserModel updated = cached.copyWith(totalScore: totalScore, streak: streak);
      await _local.cacheUser(updated);
      return Right<Failure, UserEntity>(updated);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> updateCachedDisplayName(String name) async {
    try {
      final UserModel? cached = await _local.getCachedUser();
      if (cached == null) {
        return const Left(CacheFailure(message: 'No cached user'));
      }
      final UserModel updated = cached.copyWith(name: name.trim());
      await _local.cacheUser(updated);
      return Right<Failure, UserEntity>(updated);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> mergeCachedProfileFields({
    String? name,
    String? targetExam,
    String? avatarUrl,
    bool clearAvatar = false,
  }) async {
    try {
      final UserModel? cached = await _local.getCachedUser();
      if (cached == null) {
        return const Left(CacheFailure(message: 'No cached user'));
      }
      final UserModel updated = UserModel(
        id: cached.id,
        name: name != null ? name.trim() : cached.name,
        email: cached.email,
        avatar: clearAvatar ? null : (avatarUrl ?? cached.avatar),
        totalScore: cached.totalScore,
        streak: cached.streak,
        createdAt: cached.createdAt,
        targetExam: targetExam != null ? targetExam.trim().toLowerCase() : cached.targetExam,
      );
      await _local.cacheUser(updated);
      return Right<Failure, UserEntity>(updated);
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> googleSignIn(String idToken, {String? targetExam}) async {
    try {
      final result = await _remote.googleSignIn(idToken: idToken, targetExam: targetExam);
      await _local.cacheToken(result.token);
      if (result.refreshToken != null && result.refreshToken!.isNotEmpty) {
        await _local.cacheRefreshToken(result.refreshToken!);
      } else {
        await _local.removeRefreshToken();
      }
      await _local.cacheUser(result.user);
      return Right<Failure, UserEntity>(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  // ── Forgot-password flow ──────────────────────────────────────────────────

  @override
  Future<Either<Failure, Unit>> sendForgotPasswordOtp(String email) async {
    try {
      await _remote.sendForgotPasswordOtp(email: email);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> verifyForgotPasswordOtp(String email, String otp) async {
    try {
      await _remote.verifyForgotPasswordOtp(email: email, otp: otp);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> resetPassword(String email, String otp, String newPassword) async {
    try {
      await _remote.resetPassword(email: email, otp: otp, newPassword: newPassword);
      return const Right(unit);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
