import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/walk_request_entity.dart';
import '../../domain/repositories/walk_request_repository.dart';
import '../datasources/walk_request_remote_datasource.dart';

class WalkRequestRepositoryImpl implements WalkRequestRepository {
  final WalkRequestRemoteDataSource remoteDataSource;

  WalkRequestRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, WalkRequestEntity>> createWalkRequest(
    Map<String, dynamic> requestData,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final walkRequest = await remoteDataSource.createWalkRequest(requestData);
      return Right(walkRequest);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, WalkRequestEntity>> getWalkRequest(
    String requestId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final walkRequest = await remoteDataSource.getWalkRequest(requestId);
      return Right(walkRequest);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> cancelWalkRequest(String requestId) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      await remoteDataSource.cancelWalkRequest(requestId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<WalkRequestEntity>>> getWalkHistory(
    String userId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final history = await remoteDataSource.getWalkHistory(userId);
      return Right(history);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, WalkRequestEntity?>> getActiveWalkRequest(
    String userId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final activeRequest = await remoteDataSource.getActiveWalkRequest(userId);
      return Right(activeRequest);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
