import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/matching_repository.dart';

class RejectWalkUseCase {
  final MatchingRepository repository;

  RejectWalkUseCase(this.repository);

  Future<Either<Failure, void>> call(String matchId) async {
    return await repository.rejectWalkRequest(matchId);
  }
}
