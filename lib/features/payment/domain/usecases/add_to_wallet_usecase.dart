import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/payment_repository.dart';

class AddToWalletUseCase {
  final PaymentRepository repository;

  AddToWalletUseCase(this.repository);

  Future<Either<Failure, double>> call(String userId, double amount) async {
    return await repository.addToWallet(userId, amount);
  }
}
