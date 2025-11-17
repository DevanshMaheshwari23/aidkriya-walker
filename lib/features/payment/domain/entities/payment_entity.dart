import 'package:equatable/equatable.dart';

class PaymentEntity extends Equatable {
  final String id;
  final String walkSessionId;
  final String wandererId;
  final String walkerId;
  final double totalAmount;
  final double platformCommission;
  final double walkerEarnings;
  final String paymentMethod;
  final String? razorpayPaymentId;
  final String? razorpayOrderId;
  final String? razorpaySignature;
  final String? status; // PENDING, SUCCESS, FAILED, REFUNDED
  final DateTime? createdAt;
  final DateTime? completedAt;

  const PaymentEntity({
    required this.id,
    required this.walkSessionId,
    required this.wandererId,
    required this.walkerId,
    required this.totalAmount,
    required this.platformCommission,
    required this.walkerEarnings,
    required this.paymentMethod,
    this.razorpayPaymentId,
    this.razorpayOrderId,
    this.razorpaySignature,
    this.status,
    this.createdAt,
    this.completedAt,
  });

  @override
  List<Object?> get props => [
        id,
        walkSessionId,
        wandererId,
        walkerId,
        totalAmount,
        platformCommission,
        walkerEarnings,
        paymentMethod,
        razorpayPaymentId,
        razorpayOrderId,
        razorpaySignature,
        status,
        createdAt,
        completedAt,
      ];
}
