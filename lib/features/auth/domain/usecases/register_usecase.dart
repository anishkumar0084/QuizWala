import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/auth/domain/entities/user_entity.dart';
import 'package:nebula_quiz_ai/features/auth/domain/repositories/auth_repository.dart';

class RegisterUseCase {
  RegisterUseCase(this._repository);

  final AuthRepository _repository;

  Future<Either<Failure, UserEntity>> call({
    required String name,
    required String email,
    required String password,
    String? targetExam,
  }) {
    return _repository.register(name: name, email: email, password: password, targetExam: targetExam);
  }
}
