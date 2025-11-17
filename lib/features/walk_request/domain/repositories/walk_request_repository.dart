import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/walk_request_entity.dart';

abstract class WalkRequestRepository {
  Future<Either<Failure, WalkRequestEntity>> createWalkRequest(
    Map<String, dynamic> requestData,
  );

  Future<Either<Failure, WalkRequestEntity>> getWalkRequest(String requestId);

  Future<Either<Failure, void>> cancelWalkRequest(String requestId);

  Future<Either<Failure, List<WalkRequestEntity>>> getWalkHistory(String userId);

  Future<Either<Failure, WalkRequestEntity?>> getActiveWalkRequest(String userId);
}
