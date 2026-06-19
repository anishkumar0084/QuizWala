import 'package:dartz/dartz.dart';
import 'package:nebula_quiz_ai/core/error/failures.dart';
import 'package:nebula_quiz_ai/features/profile/domain/entities/profile_entity.dart';
import 'package:nebula_quiz_ai/features/profile/domain/repositories/profile_repository.dart';

class UploadProfileAvatarUseCase {
  UploadProfileAvatarUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Either<Failure, ProfileEntity>> call(List<int> bytes, {required String filename}) =>
      _repository.uploadAvatar(bytes, filename: filename);
}
