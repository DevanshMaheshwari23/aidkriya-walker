import '../../domain/entities/payment_entity.dart';

class PaymentModel extends PaymentEntity {
  PaymentModel({
    required String id,
    required String walkSessionId,
    required String wandererId,
    required String walkerId,
    required double totalAmount,
    required double platformCommission,
    required double walkerEarnings,
    required String paymentMethod,
    String? razorpayPaymentId,
    String? razorpayOrderId,
    String? razorpaySignature,
    String? status,
    DateTime? createdAt,
    DateTime? completedAt,
  }) : super(
          id: id,
          walkSessionId: walkSessionId,
          wandererId: wandererId,
          walkerId: walkerId,
          totalAmount: totalAmount,
          platformCommission: platformCommission,
          walkerEarnings: walkerEarnings,
          paymentMethod: paymentMethod,
          razorpayPaymentId: razorpayPaymentId,
          razorpayOrderId: razorpayOrderId,
          razorpaySignature: razorpaySignature,
          status: status,
          createdAt: createdAt,
          completedAt: completedAt,
        );

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['id'] as String,
      walkSessionId: json['walk_session_id'] as String,
      wandererId: json['wanderer_id'] as String,
      walkerId: json['walker_id'] as String,
      totalAmount: (json['total_amount'] as num).toDouble(),
      platformCommission: (json['platform_commission'] as num).toDouble(),
      walkerEarnings: (json['walker_earnings'] as num).toDouble(),
      paymentMethod: json['payment_method'] as String,
      razorpayPaymentId: json['razorpay_payment_id'] as String?,
      razorpayOrderId: json['razorpay_order_id'] as String?,
      razorpaySignature: json['razorpay_signature'] as String?,
      status: json['status'] as String?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'walk_session_id': walkSessionId,
      'wanderer_id': wandererId,
      'walker_id': walkerId,
      'total_amount': totalAmount,
      'platform_commission': platformCommission,
      'walker_earnings': walkerEarnings,
      'payment_method': paymentMethod,
      'razorpay_payment_id': razorpayPaymentId,
      'razorpay_order_id': razorpayOrderId,
      'razorpay_signature': razorpaySignature,
      'status': status,
      'created_at': createdAt?.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
    };
  }
}
