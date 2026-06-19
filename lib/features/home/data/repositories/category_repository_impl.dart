import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/constants/storage_keys.dart';
import 'package:nebula_quiz_ai/core/error/exceptions.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/core/storage/local_storage.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nebula_quiz_ai/features/auth/domain/repositories/auth_repository.dart';
import 'package:nebula_quiz_ai/features/home/data/datasources/category_remote_datasource.dart';
import 'package:nebula_quiz_ai/features/home/domain/entities/category_entity.dart';
import 'package:nebula_quiz_ai/features/home/domain/repositories/category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  CategoryRepositoryImpl(this._remote, this._localStorage, this._authRepository);

  final CategoryRemoteDataSource _remote;
  final LocalStorage _localStorage;
  final AuthRepository _authRepository;

  /// Server `targetExam` wins for signed-in users; otherwise local pick from register / onboarding.
  Future<String> _resolvedStudyGoalSlug() async {
    final Either<Failure, UserEntity?> userResult = await _authRepository.currentUser();
    final String fromUser = userResult.fold(
      (_) => '',
      (UserEntity? u) => (u?.targetExam ?? '').trim().toLowerCase(),
    );
    if (fromUser.isNotEmpty) {
      unawaited(_localStorage.setString(StorageKeys.userTargetExam, fromUser));
      return fromUser;
    }

    final String stored = ((await _localStorage.getString(StorageKeys.userTargetExam)) ?? '')
        .trim()
        .toLowerCase();
    if (stored.isNotEmpty) {
      return stored;
    }

    final String pending =
        ((await _localStorage.getString(StorageKeys.pendingTargetExam)) ?? '').trim().toLowerCase();
    if (pending.isNotEmpty) {
      return pending;
    }

    return 'general';
  }

  @override
  Future<Either<Failure, List<CategoryEntity>>> getCategories() async {
    try {
      final String goal = await _resolvedStudyGoalSlug();
      final list = await _remote.fetchCategories(goalSlug: goal);
      return Right<Failure, List<CategoryEntity>>(list);
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, code: e.code));
    } catch (e) {
      return Left(ServerFailure(message: e.toString()));
    }
  }
}
