import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/match_entity.dart';
import '../repositories/matching_repository.dart';

class AcceptWalkUseCase {
  final MatchingRepository repository;

  AcceptWalkUseCase(this.repository);

  Future<Either<Failure, MatchEntity>> call(String matchId) async {
    return await repository.acceptWalkRequest(matchId);
  }
}
