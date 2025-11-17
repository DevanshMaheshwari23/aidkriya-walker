import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/payment_entity.dart';
import '../repositories/payment_repository.dart';

class VerifyPaymentUseCase {
  final PaymentRepository repository;

  VerifyPaymentUseCase(this.repository);

  Future<Either<Failure, PaymentEntity>> call(
    Map<String, dynamic> paymentData,
  ) async {
    return await repository.verifyPayment(paymentData);
  }
}
