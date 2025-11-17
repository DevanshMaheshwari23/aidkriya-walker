import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/walk_session_entity.dart';
import '../repositories/tracking_repository.dart';

class StartTrackingUseCase {
  final TrackingRepository repository;

  StartTrackingUseCase(this.repository);

  Future<Either<Failure, WalkSessionEntity>> call(
    Map<String, dynamic> sessionData,
  ) async {
    return await repository.startWalkSession(sessionData);
  }
}
