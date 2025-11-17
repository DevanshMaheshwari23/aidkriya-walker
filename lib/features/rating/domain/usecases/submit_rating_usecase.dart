import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/rating_entity.dart';
import '../repositories/rating_repository.dart';

class SubmitRatingUseCase {
  final RatingRepository repository;

  SubmitRatingUseCase(this.repository);

  Future<Either<Failure, RatingEntity>> call(
    Map<String, dynamic> ratingData,
  ) async {
    return await repository.submitRating(ratingData);
  }
}
