import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/walk_request_repository.dart';

class CancelWalkRequestUseCase {
  final WalkRequestRepository repository;

  CancelWalkRequestUseCase(this.repository);

  Future<Either<Failure, void>> call(String requestId) async {
    return await repository.cancelWalkRequest(requestId);
  }
}
