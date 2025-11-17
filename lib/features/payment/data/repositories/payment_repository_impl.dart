import 'package:dartz/dartz.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/network/network_info.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/payment_repository.dart';
import '../datasources/payment_remote_datasource.dart';
import '../datasources/razorpay_service.dart';

class PaymentRepositoryImpl implements PaymentRepository {
  final PaymentRemoteDataSource remoteDataSource;
  final RazorpayService razorpayService;

  PaymentRepositoryImpl({
    required this.remoteDataSource,
    required this.razorpayService,
  });

  @override
  Future<Either<Failure, Map<String, dynamic>>> createPaymentOrder(
    String walkSessionId,
    int durationMinutes,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final order = await remoteDataSource.createPaymentOrder(
        walkSessionId,
        durationMinutes,
      );
      return Right(order);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> processPayment({
    required String orderId,
    required double amount,
    required String name,
    required String email,
    required String phone,
    required String description,
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onError,
  }) async {
    try {
      await razorpayService.openCheckout(
        orderId: orderId,
        amount: amount,
        name: name,
        email: email,
        phone: phone,
        description: description,
        onSuccess: onSuccess,
        onError: onError,
      );
      return const Right(null);
    } on PaymentException catch (e) {
      return Left(PaymentFailure(e.message));
    } catch (e) {
      return Left(PaymentFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, PaymentEntity>> verifyPayment(
    Map<String, dynamic> paymentData,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final payment = await remoteDataSource.verifyPayment(paymentData);
      return Right(payment);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, List<TransactionEntity>>> getTransactionHistory(
    String userId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final transactions = await remoteDataSource.getTransactionHistory(userId);
      return Right(transactions);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, PaymentEntity>> getPaymentDetails(
    String paymentId,
  ) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final payment = await remoteDataSource.getPaymentDetails(paymentId);
      return Right(payment);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, double>> addToWallet(String userId, double amount) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final balance = await remoteDataSource.addToWallet(userId, amount);
      return Right(balance);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  Future<Either<Failure, double>> getWalletBalance(String userId) async {
    try {
      if (!await NetworkInfo.isConnected) {
        return Left(NetworkFailure('No internet connection'));
      }

      final balance = await remoteDataSource.getWalletBalance(userId);
      return Right(balance);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }

  @override
  void dispose() {
    razorpayService.dispose();
  }
}
