import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/walk_session_entity.dart';
import '../repositories/tracking_repository.dart';

class GetWalkSessionUseCase {
  final TrackingRepository repository;

  GetWalkSessionUseCase(this.repository);

  Future<Either<Failure, WalkSessionEntity>> call(String sessionId) async {
    return await repository.getWalkSession(sessionId);
  }
}
