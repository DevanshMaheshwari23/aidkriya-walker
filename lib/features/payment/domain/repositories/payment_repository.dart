import 'package:dartz/dartz.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../../core/errors/failures.dart';
import '../entities/payment_entity.dart';
import '../entities/transaction_entity.dart';

abstract class PaymentRepository {
  Future<Either<Failure, Map<String, dynamic>>> createPaymentOrder(
    String walkSessionId,
    int durationMinutes,
  );

  Future<Either<Failure, void>> processPayment({
    required String orderId,
    required double amount,
    required String name,
    required String email,
    required String phone,
    required String description,
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onError,
  });

  Future<Either<Failure, PaymentEntity>> verifyPayment(
    Map<String, dynamic> paymentData,
  );

  Future<Either<Failure, List<TransactionEntity>>> getTransactionHistory(
    String userId,
  );

  Future<Either<Failure, PaymentEntity>> getPaymentDetails(String paymentId);

  Future<Either<Failure, double>> addToWallet(String userId, double amount);

  Future<Either<Failure, double>> getWalletBalance(String userId);

  void dispose();
}
