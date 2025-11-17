import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class CreateProfileUseCase {
  final ProfileRepository repository;

  CreateProfileUseCase(this.repository);

  Future<Either<Failure, ProfileEntity>> call(
    Map<String, dynamic> profileData,
  ) async {
    return await repository.createProfile(profileData);
  }
}
