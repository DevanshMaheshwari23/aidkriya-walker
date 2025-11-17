import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/entities/walk_session_entity.dart';
import '../../domain/repositories/tracking_repository.dart';
import '../datasources/location_datasource.dart';
import '../datasources/tracking_remote_datasource.dart';
import '../models/location_model.dart';

class TrackingRepositoryImpl implements TrackingRepository {
  final TrackingRemoteDataSource remoteDataSource;
  final LocationDataSource locationDataSource;

  TrackingRepositoryImpl({
    required this.remoteDataSource,
    required this.locationDataSource,
  });

  @override
  Future<Either<Failure, WalkSessionEntity>> startWalkSession(
    Map<String, dynamic> sessionData,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final session = await remoteDataSource.startWalkSession(sessionData);
      return Right(session);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Stream<LocationEntity> getLocationStream() {
    try {
      return locationDataSource.startLocationTracking();
    } catch (e) {
      throw LocationException('Error starting location stream: $e');
    }
  }

  @override
  Future<Either<Failure, void>> updateLocation(
    String sessionId,
    LocationEntity location,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      await remoteDataSource.updateLocation(
        sessionId,
        location as LocationModel,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, WalkSessionEntity>> endWalkSession(
    String sessionId,
    Map<String, dynamic> endData,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      locationDataSource.stopLocationTracking();
      final session = await remoteDataSource.endWalkSession(sessionId, endData);
      return Right(session);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, WalkSessionEntity>> getWalkSession(
    String sessionId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final session = await remoteDataSource.getWalkSession(sessionId);
      return Right(session);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, LocationEntity>> getPartnerLocation(
    String sessionId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final location = await remoteDataSource.getPartnerLocation(sessionId);
      return Right(location);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> sendSOSAlert(
    String sessionId,
    LocationEntity location,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      await remoteDataSource.sendSOSAlert(
        sessionId,
        location as LocationModel,
      );
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  double calculateDistance(LocationEntity from, LocationEntity to) {
    return locationDataSource.calculateDistance(
      from as LocationModel,
      to as LocationModel,
    );
  }

  @override
  void stopLocationTracking() {
    locationDataSource.stopLocationTracking();
  }
}
