import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/constants/app_constants.dart';
import '../models/payment_model.dart';
import '../models/transaction_model.dart';

class PaymentRemoteDataSource {
  final DioClient _dioClient;

  PaymentRemoteDataSource({required DioClient dioClient})
      : _dioClient = dioClient;

  // Calculate fare and create payment order
  Future<Map<String, dynamic>> createPaymentOrder(
    String walkSessionId,
    int durationMinutes,
  ) async {
    try {
      // Calculate fare based on duration (example: ₹50 per 30 minutes)
      final baseRate = 50.0; // ₹50 per 30 minutes
      final totalAmount = (durationMinutes / 30) * baseRate;
      
      // Calculate commission (25%)
      final platformCommission = totalAmount * AppConstants.platformCommissionRate;
      final walkerEarnings = totalAmount - platformCommission;

      final response = await _dioClient.dio.post(
        '/payment/create-order',
        data: {
          'walk_session_id': walkSessionId,
          'total_amount': totalAmount,
          'platform_commission': platformCommission,
          'walker_earnings': walkerEarnings,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        throw ServerException('Failed to create payment order');
      }
    } catch (e) {
      throw ServerException('Error creating payment order: $e');
    }
  }

  // Verify payment signature
  Future<PaymentModel> verifyPayment(Map<String, dynamic> paymentData) async {
    try {
      final response = await _dioClient.dio.post(
        '/payment/verify',
        data: paymentData,
      );

      if (response.statusCode == 200) {
        return PaymentModel.fromJson(response.data);
      } else {
        throw ServerException('Payment verification failed');
      }
    } catch (e) {
      throw ServerException('Error verifying payment: $e');
    }
  }

  // Get transaction history
  Future<List<TransactionModel>> getTransactionHistory(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/payment/transactions/$userId',
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => TransactionModel.fromJson(json)).toList();
      } else {
        throw ServerException('Failed to fetch transaction history');
      }
    } catch (e) {
      throw ServerException('Error fetching transaction history: $e');
    }
  }

  // Get payment details
  Future<PaymentModel> getPaymentDetails(String paymentId) async {
    try {
      final response = await _dioClient.dio.get(
        '/payment/$paymentId',
      );

      if (response.statusCode == 200) {
        return PaymentModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch payment details');
      }
    } catch (e) {
      throw ServerException('Error fetching payment details: $e');
    }
  }

  // Process refund
  Future<void> processRefund(String paymentId, String reason) async {
    try {
      final response = await _dioClient.dio.post(
        '/payment/refund',
        data: {
          'payment_id': paymentId,
          'reason': reason,
        },
      );

      if (response.statusCode != 200) {
        throw ServerException('Failed to process refund');
      }
    } catch (e) {
      throw ServerException('Error processing refund: $e');
    }
  }

  // Add money to wallet
  Future<double> addToWallet(String userId, double amount) async {
    try {
      final response = await _dioClient.dio.post(
        '/payment/add-to-wallet',
        data: {
          'user_id': userId,
          'amount': amount,
        },
      );

      if (response.statusCode == 200) {
        return (response.data['wallet_balance'] as num).toDouble();
      } else {
        throw ServerException('Failed to add money to wallet');
      }
    } catch (e) {
      throw ServerException('Error adding to wallet: $e');
    }
  }

  // Get wallet balance
  Future<double> getWalletBalance(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/payment/wallet/$userId',
      );

      if (response.statusCode == 200) {
        return (response.data['balance'] as num).toDouble();
      } else {
        throw ServerException('Failed to fetch wallet balance');
      }
    } catch (e) {
      throw ServerException('Error fetching wallet balance: $e');
    }
  }
}
