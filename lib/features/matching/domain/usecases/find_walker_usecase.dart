import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/match_entity.dart';
import '../repositories/matching_repository.dart';

class FindWalkerUseCase {
  final MatchingRepository repository;

  FindWalkerUseCase(this.repository);

  Future<Either<Failure, List<MatchEntity>>> call(String walkRequestId) async {
    return await repository.findWalkers(walkRequestId);
  }
}
