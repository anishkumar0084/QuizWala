import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({required String email, required String password});
  Future<Either<Failure, UserEntity>> register({
    required String name,
    required String email,
    required String password,
    String? targetExam,
  });
  Future<Either<Failure, Unit>> logout();
  Future<Either<Failure, UserEntity?>> currentUser();

  /// Updates locally cached user name (after server profile PATCH).
  Future<Either<Failure, UserEntity>> updateCachedDisplayName(String name);

  /// Merges profile / avatar fields into the cached user (name, goal slug, avatar URL).
  Future<Either<Failure, UserEntity>> mergeCachedProfileFields({
    String? name,
    String? targetExam,
    String? avatarUrl,
    bool clearAvatar = false,
  });

  /// Merges server totals into cached user (after quiz submit or GET profile).
  Future<Either<Failure, UserEntity>> updateCachedUserStats({
    required int totalScore,
    required int streak,
  });

  // ── Social auth ──────────────────────────────────────────────────────────
  /// Exchanges a Google idToken for a backend JWT.
  Future<Either<Failure, UserEntity>> googleSignIn(String idToken, {String? targetExam});

  // ── Forgot-password flow ────────────────────────────────────────────────
  Future<Either<Failure, Unit>> sendForgotPasswordOtp(String email);
  Future<Either<Failure, Unit>> verifyForgotPasswordOtp(String email, String otp);
  Future<Either<Failure, Unit>> resetPassword(String email, String otp, String newPassword);
}
