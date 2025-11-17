import '../../domain/entities/transaction_entity.dart';

class TransactionModel extends TransactionEntity {
  TransactionModel({
    required String id,
    required String userId,
    required String type,
    required double amount,
    required String description,
    required DateTime timestamp,
    String? referenceId,
    String? status,
  }) : super(
          id: id,
          userId: userId,
          type: type,
          amount: amount,
          description: description,
          timestamp: timestamp,
          referenceId: referenceId,
          status: status,
        );

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      type: json['type'] as String,
      amount: (json['amount'] as num).toDouble(),
      description: json['description'] as String,
      timestamp: DateTime.parse(json['timestamp']),
      referenceId: json['reference_id'] as String?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'type': type,
      'amount': amount,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
      'reference_id': referenceId,
      'status': status,
    };
  }
}
