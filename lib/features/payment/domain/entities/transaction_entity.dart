import 'package:equatable/equatable.dart';

class TransactionEntity extends Equatable {
  final String id;
  final String userId;
  final String type; // PAYMENT, REFUND, WALLET_CREDIT, WALLET_DEBIT, EARNING
  final double amount;
  final String description;
  final DateTime timestamp;
  final String? referenceId;
  final String? status;

  const TransactionEntity({
    required this.id,
    required this.userId,
    required this.type,
    required this.amount,
    required this.description,
    required this.timestamp,
    this.referenceId,
    this.status,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        type,
        amount,
        description,
        timestamp,
        referenceId,
        status,
      ];
}
