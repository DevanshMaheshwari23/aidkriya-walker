import 'package:dartz/dartz.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/payment_repository.dart';

class ProcessPaymentUseCase {
  final PaymentRepository repository;

  ProcessPaymentUseCase(this.repository);

  Future<Either<Failure, void>> call({
    required String orderId,
    required double amount,
    required String name,
    required String email,
    required String phone,
    required String description,
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onError,
  }) async {
    return await repository.processPayment(
      orderId: orderId,
      amount: amount,
      name: name,
      email: email,
      phone: phone,
      description: description,
      onSuccess: onSuccess,
      onError: onError,
    );
  }
}
