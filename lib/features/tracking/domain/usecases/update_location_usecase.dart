import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/location_entity.dart';
import '../repositories/tracking_repository.dart';

class UpdateLocationUseCase {
  final TrackingRepository repository;

  UpdateLocationUseCase(this.repository);

  Future<Either<Failure, void>> call(
    String sessionId,
    LocationEntity location,
  ) async {
    return await repository.updateLocation(sessionId, location);
  }
}
