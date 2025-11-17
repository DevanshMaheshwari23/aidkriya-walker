import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/review_entity.dart';
import '../repositories/rating_repository.dart';

class GetUserRatingsUseCase {
  final RatingRepository repository;

  GetUserRatingsUseCase(this.repository);

  Future<Either<Failure, List<ReviewEntity>>> call(String userId) async {
    return await repository.getUserRatings(userId);
  }
}
