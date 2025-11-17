import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/rating_entity.dart';
import '../../domain/entities/review_entity.dart';
import '../../domain/repositories/rating_repository.dart';
import '../datasources/rating_remote_datasource.dart';

class RatingRepositoryImpl implements RatingRepository {
  final RatingRemoteDataSource remoteDataSource;

  RatingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, RatingEntity>> submitRating(
    Map<String, dynamic> ratingData,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final rating = await remoteDataSource.submitRating(ratingData);
      return Right(rating);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<ReviewEntity>>> getUserRatings(
    String userId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final ratings = await remoteDataSource.getUserRatings(userId);
      return Right(ratings);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getAverageRating(
    String userId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final avgRating = await remoteDataSource.getAverageRating(userId);
      return Right(avgRating);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, bool>> hasRatedSession(
    String walkSessionId,
    String userId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final hasRated = await remoteDataSource.hasRatedSession(
        walkSessionId,
        userId,
      );
      return Right(hasRated);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> reportReview(
    String ratingId,
    String reason,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      await remoteDataSource.reportReview(ratingId, reason);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
