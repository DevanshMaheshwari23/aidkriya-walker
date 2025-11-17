import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/walk_session_entity.dart';
import '../repositories/tracking_repository.dart';

class EndTrackingUseCase {
  final TrackingRepository repository;

  EndTrackingUseCase(this.repository);

  Future<Either<Failure, WalkSessionEntity>> call(
    String sessionId,
    Map<String, dynamic> endData,
  ) async {
    return await repository.endWalkSession(sessionId, endData);
  }
}
