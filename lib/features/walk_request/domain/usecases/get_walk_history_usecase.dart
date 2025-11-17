import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/walk_request_entity.dart';
import '../repositories/walk_request_repository.dart';

class GetWalkHistoryUseCase {
  final WalkRequestRepository repository;

  GetWalkHistoryUseCase(this.repository);

  Future<Either<Failure, List<WalkRequestEntity>>> call(String userId) async {
    return await repository.getWalkHistory(userId);
  }
}
