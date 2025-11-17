import 'package:razorpay_flutter/razorpay_flutter.dart';
import '../../../../core/errors/exceptions.dart';

class RazorpayService {
  static const String _apiKey = 'YOUR_RAZORPAY_KEY_ID'; // Replace with actual key
  late Razorpay _razorpay;

  // Callback functions
  Function(PaymentSuccessResponse)? _onPaymentSuccess;
  Function(PaymentFailureResponse)? _onPaymentError;
  Function(ExternalWalletResponse)? _onExternalWallet;

  RazorpayService() {
    _razorpay = Razorpay();
    _attachEventListeners();
  }

  void _attachEventListeners() {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    if (_onPaymentSuccess != null) {
      _onPaymentSuccess!(response);
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    if (_onPaymentError != null) {
      _onPaymentError!(response);
    }
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    if (_onExternalWallet != null) {
      _onExternalWallet!(response);
    }
  }

  // Open Razorpay checkout
  Future<void> openCheckout({
    required String orderId,
    required double amount,
    required String name,
    required String email,
    required String phone,
    required String description,
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onError,
    Function(ExternalWalletResponse)? onExternalWallet,
  }) async {
    try {
      // Set callbacks
      _onPaymentSuccess = onSuccess;
      _onPaymentError = onError;
      _onExternalWallet = onExternalWallet;

      var options = {
        'key': _apiKey,
        'amount': (amount * 100).toInt(), // Amount in paise
        'order_id': orderId,
        'name': 'aidKRIYA Walker',
        'description': description,
        'prefill': {
          'contact': phone,
          'email': email,
        },
        'theme': {
          'color': '#2E7D32', // Your app primary color
        },
        'modal': {
          'ondismiss': () {
            throw PaymentException('Payment cancelled by user');
          }
        }
      };

      _razorpay.open(options);
    } catch (e) {
      throw PaymentException('Error opening Razorpay checkout: $e');
    }
  }

  void dispose() {
    _razorpay.clear();
  }
}
