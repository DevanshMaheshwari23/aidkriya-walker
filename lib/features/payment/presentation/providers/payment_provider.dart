import 'package:flutter/material.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../domain/entities/payment_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/usecases/process_payment_usecase.dart';
import '../../domain/usecases/verify_payment_usecase.dart';
import '../../domain/usecases/get_transaction_history_usecase.dart';
import '../../domain/usecases/add_to_wallet_usecase.dart';
import '../../domain/repositories/payment_repository.dart';
import '../../../../core/constants/app_constants.dart';

class PaymentProvider with ChangeNotifier {
  final ProcessPaymentUseCase processPaymentUseCase;
  final VerifyPaymentUseCase verifyPaymentUseCase;
  final GetTransactionHistoryUseCase getTransactionHistoryUseCase;
  final AddToWalletUseCase addToWalletUseCase;
  final PaymentRepository paymentRepository;

  PaymentProvider({
    required this.processPaymentUseCase,
    required this.verifyPaymentUseCase,
    required this.getTransactionHistoryUseCase,
    required this.addToWalletUseCase,
    required this.paymentRepository,
  });

  // State
  PaymentEntity? _currentPayment;
  List<TransactionEntity> _transactions = [];
  double _walletBalance = 0.0;
  bool _isLoading = false;
  String? _error;

  // Payment calculation
  double _totalAmount = 0.0;
  double _platformCommission = 0.0;
  double _walkerEarnings = 0.0;

  // Getters
  PaymentEntity? get currentPayment => _currentPayment;
  List<TransactionEntity> get transactions => _transactions;
  double get walletBalance => _walletBalance;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get totalAmount => _totalAmount;
  double get platformCommission => _platformCommission;
  double get walkerEarnings => _walkerEarnings;

  // Loading & error management
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _error = message;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Calculate fare based on duration
  void calculateFare(int durationMinutes) {
    // Base rate: ₹50 per 30 minutes
    const baseRate = 50.0;
    _totalAmount = (durationMinutes / 30) * baseRate;
    
    // Calculate 25% commission
    _platformCommission = _totalAmount * AppConstants.platformCommissionRate;
    _walkerEarnings = _totalAmount - _platformCommission;
    
    notifyListeners();
  }

  // Create payment order and initiate payment
  Future<bool> initiatePayment({
    required String walkSessionId,
    required int durationMinutes,
    required String userName,
    required String userEmail,
    required String userPhone,
    required Function(PaymentEntity) onPaymentSuccess,
  }) async {
    _setLoading(true);
    _setError(null);

    // Calculate fare
    calculateFare(durationMinutes);

    // Create order on server
    final orderResult = await paymentRepository.createPaymentOrder(
      walkSessionId,
      durationMinutes,
    );

    return orderResult.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (orderData) async {
        final orderId = orderData['order_id'] as String;
        final amount = orderData['amount'] as double;

        // Process payment with Razorpay
        final paymentResult = await processPaymentUseCase.call(
          orderId: orderId,
          amount: amount,
          name: userName,
          email: userEmail,
          phone: userPhone,
          description: 'Payment for walk session',
          onSuccess: (response) async {
            // Verify payment on success
            await _verifyAndCompletePayment(
              response,
              walkSessionId,
              onPaymentSuccess,
            );
          },
          onError: (response) {
            _setError('Payment failed: ${response.message}');
            _setLoading(false);
          },
        );

        return paymentResult.fold(
          (failure) {
            _setError(failure.message);
            _setLoading(false);
            return false;
          },
          (_) {
            // Payment initiated successfully
            _setLoading(false);
            return true;
          },
        );
      },
    );
  }

  // Verify payment after successful Razorpay response
  Future<void> _verifyAndCompletePayment(
    PaymentSuccessResponse response,
    String walkSessionId,
    Function(PaymentEntity) onPaymentSuccess,
  ) async {
    final paymentData = {
      'walk_session_id': walkSessionId,
      'razorpay_payment_id': response.paymentId,
      'razorpay_order_id': response.orderId,
      'razorpay_signature': response.signature,
      'total_amount': _totalAmount,
      'platform_commission': _platformCommission,
      'walker_earnings': _walkerEarnings,
      'status': 'SUCCESS',
    };

    final result = await verifyPaymentUseCase.call(paymentData);

    result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
      },
      (payment) {
        _currentPayment = payment;
        _setLoading(false);
        onPaymentSuccess(payment);
      },
    );
  }

  // Fetch transaction history
  Future<void> fetchTransactionHistory(String userId) async {
    _setLoading(true);
    _setError(null);

    final result = await getTransactionHistoryUseCase.call(userId);

    result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
      },
      (transactions) {
        _transactions = transactions;
        _setLoading(false);
      },
    );
  }

  // Fetch wallet balance
  Future<void> fetchWalletBalance(String userId) async {
    final result = await paymentRepository.getWalletBalance(userId);

    result.fold(
      (failure) => _setError(failure.message),
      (balance) {
        _walletBalance = balance;
        notifyListeners();
      },
    );
  }

  // Add money to wallet
  Future<bool> addMoneyToWallet(String userId, double amount) async {
    _setLoading(true);
    _setError(null);

    final result = await addToWalletUseCase.call(userId, amount);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (newBalance) {
        _walletBalance = newBalance;
        _setLoading(false);
        return true;
      },
    );
  }

  // Reset payment state
  void resetPayment() {
    _currentPayment = null;
    _totalAmount = 0.0;
    _platformCommission = 0.0;
    _walkerEarnings = 0.0;
    _error = null;
    notifyListeners();
  }

  @override
  void dispose() {
    paymentRepository.dispose();
    super.dispose();
  }
}
