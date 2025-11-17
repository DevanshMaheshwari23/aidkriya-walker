import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/rating_repository.dart';

class GetAverageRatingUseCase {
  final RatingRepository repository;

  GetAverageRatingUseCase(this.repository);

  Future<Either<Failure, Map<String, dynamic>>> call(String userId) async {
    return await repository.getAverageRating(userId);
  }
}
