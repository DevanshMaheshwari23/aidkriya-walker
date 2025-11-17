import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/rating_entity.dart';
import '../entities/review_entity.dart';

abstract class RatingRepository {
  Future<Either<Failure, RatingEntity>> submitRating(
    Map<String, dynamic> ratingData,
  );

  Future<Either<Failure, List<ReviewEntity>>> getUserRatings(String userId);

  Future<Either<Failure, Map<String, dynamic>>> getAverageRating(String userId);

  Future<Either<Failure, bool>> hasRatedSession(
    String walkSessionId,
    String userId,
  );

  Future<Either<Failure, void>> reportReview(String ratingId, String reason);
}
