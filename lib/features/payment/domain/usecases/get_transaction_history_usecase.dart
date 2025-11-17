import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/transaction_entity.dart';
import '../repositories/payment_repository.dart';

class GetTransactionHistoryUseCase {
  final PaymentRepository repository;

  GetTransactionHistoryUseCase(this.repository);

  Future<Either<Failure, List<TransactionEntity>>> call(String userId) async {
    return await repository.getTransactionHistory(userId);
  }
}
