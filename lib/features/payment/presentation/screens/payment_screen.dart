import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../providers/payment_provider.dart';
import '../widgets/fare_breakdown_widget.dart';
import '../widgets/payment_method_selector.dart';
import '../../domain/entities/payment_entity.dart';

class PaymentScreen extends StatefulWidget {
  final String walkSessionId;
  final int durationMinutes;

  const PaymentScreen({
    Key? key,
    required this.walkSessionId,
    required this.durationMinutes,
  }) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedPaymentMethod = 'UPI';

  @override
  void initState() {
    super.initState();
    // Calculate fare on screen load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PaymentProvider>().calculateFare(widget.durationMinutes);
    });
  }

  Future<void> _processPayment() async {
    final provider = context.read<PaymentProvider>();
    final userId = StorageService.getUserId()!;
    
    // Get user details (you should fetch these from profile)
    final userName = 'User Name'; // Replace with actual user name
    final userEmail = 'user@example.com'; // Replace with actual email
    final userPhone = '9876543210'; // Replace with actual phone

    final success = await provider.initiatePayment(
      walkSessionId: widget.walkSessionId,
      durationMinutes: widget.durationMinutes,
      userName: userName,
      userEmail: userEmail,
      userPhone: userPhone,
      onPaymentSuccess: (payment) {
        _onPaymentSuccess(payment);
      },
    );

    if (!success && provider.error != null) {
      _showSnackBar(provider.error!);
    }
  }

  void _onPaymentSuccess(PaymentEntity payment) {
    _showSnackBar('Payment successful!');
    
    // Navigate to rating screen
    Navigator.pushReplacementNamed(
      context,
      '/rate-walk',
      arguments: widget.walkSessionId,
    );
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment'),
        elevation: 0,
      ),
      body: Consumer<PaymentProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Success message
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: AppColors.success),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Walk completed successfully! Please proceed with payment.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // Fare breakdown
                FareBreakdownWidget(
                  totalAmount: provider.totalAmount,
                  platformCommission: provider.platformCommission,
                  walkerEarnings: provider.walkerEarnings,
                  durationMinutes: widget.durationMinutes,
                ),
                const SizedBox(height: 24),

                // Payment method selector
                PaymentMethodSelector(
                  selectedMethod: _selectedPaymentMethod,
                  onMethodSelected: (method) {
                    setState(() {
                      _selectedPaymentMethod = method;
                    });
                  },
                ),
                const SizedBox(height: 32),

                // Pay button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: provider.isLoading ? null : _processPayment,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: provider.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : Text('Pay ₹${provider.totalAmount.toStringAsFixed(2)}'),
                  ),
                ),
                const SizedBox(height: 16),

                // Secure payment message
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.lock_outline,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Secure payment powered by Razorpay',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
