import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/match_entity.dart';

abstract class MatchingRepository {
  Future<Either<Failure, List<MatchEntity>>> findWalkers(String walkRequestId);
  
  Future<Either<Failure, MatchEntity>> acceptWalkRequest(String matchId);
  
  Future<Either<Failure, void>> rejectWalkRequest(String matchId);
  
  Future<Either<Failure, List<MatchEntity>>> getPendingRequests(String walkerId);
}
