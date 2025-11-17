import 'dart:io';
import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/profile_entity.dart';
import '../entities/verification_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileEntity>> createProfile(
    Map<String, dynamic> profileData,
  );

  Future<Either<Failure, ProfileEntity>> getProfile(String userId);

  Future<Either<Failure, ProfileEntity>> updateProfile(
    String profileId,
    Map<String, dynamic> updates,
  );

  Future<Either<Failure, String>> uploadProfileImage(
    String userId,
    File imageFile,
  );

  Future<Either<Failure, List<String>>> uploadMultipleImages(
    String userId,
    List<File> imageFiles,
  );

  Future<Either<Failure, VerificationEntity>> submitVerification(
    Map<String, dynamic> verificationData,
    File documentImage,
  );

  Future<Either<Failure, VerificationEntity>> getVerificationStatus(
    String userId,
  );
}
