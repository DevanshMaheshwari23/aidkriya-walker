import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/verification_entity.dart';
import '../repositories/profile_repository.dart';

class SubmitVerificationUseCase {
  final ProfileRepository repository;

  SubmitVerificationUseCase(this.repository);

  Future<Either<Failure, VerificationEntity>> call(
    Map<String, dynamic> verificationData,
    File documentImage,
  ) async {
    return await repository.submitVerification(verificationData, documentImage);
  }
}
