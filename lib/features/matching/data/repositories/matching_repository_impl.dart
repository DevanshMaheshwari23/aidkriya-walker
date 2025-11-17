import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/match_entity.dart';
import '../../domain/repositories/matching_repository.dart';
import '../datasources/matching_remote_datasource.dart';

class MatchingRepositoryImpl implements MatchingRepository {
  final MatchingRemoteDataSource remoteDataSource;

  MatchingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<MatchEntity>>> findWalkers(
    String walkRequestId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final matches = await remoteDataSource.findWalkers(walkRequestId);
      return Right(matches);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, MatchEntity>> acceptWalkRequest(String matchId) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final match = await remoteDataSource.acceptWalkRequest(matchId);
      return Right(match);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> rejectWalkRequest(String matchId) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      await remoteDataSource.rejectWalkRequest(matchId);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<MatchEntity>>> getPendingRequests(
    String walkerId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final requests = await remoteDataSource.getPendingRequests(walkerId);
      return Right(requests);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
