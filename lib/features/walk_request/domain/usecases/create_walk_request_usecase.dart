import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/walk_request_entity.dart';
import '../repositories/walk_request_repository.dart';

class CreateWalkRequestUseCase {
  final WalkRequestRepository repository;

  CreateWalkRequestUseCase(this.repository);

  Future<Either<Failure, WalkRequestEntity>> call(
    Map<String, dynamic> requestData,
  ) async {
    return await repository.createWalkRequest(requestData);
  }
}
