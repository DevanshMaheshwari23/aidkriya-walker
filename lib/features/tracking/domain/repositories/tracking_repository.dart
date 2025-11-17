import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/location_entity.dart';
import '../entities/walk_session_entity.dart';

abstract class TrackingRepository {
  Future<Either<Failure, WalkSessionEntity>> startWalkSession(
    Map<String, dynamic> sessionData,
  );

  Stream<LocationEntity> getLocationStream();

  Future<Either<Failure, void>> updateLocation(
    String sessionId,
    LocationEntity location,
  );

  Future<Either<Failure, WalkSessionEntity>> endWalkSession(
    String sessionId,
    Map<String, dynamic> endData,
  );

  Future<Either<Failure, WalkSessionEntity>> getWalkSession(String sessionId);

  Future<Either<Failure, LocationEntity>> getPartnerLocation(String sessionId);

  Future<Either<Failure, void>> sendSOSAlert(
    String sessionId,
    LocationEntity location,
  );

  double calculateDistance(LocationEntity from, LocationEntity to);

  void stopLocationTracking();
}
