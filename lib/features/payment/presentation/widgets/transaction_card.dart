import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/transaction_entity.dart';

class TransactionCard extends StatelessWidget {
  final TransactionEntity transaction;

  const TransactionCard({
    Key? key,
    required this.transaction,
  }) : super(key: key);

  Color _getTypeColor() {
    switch (transaction.type) {
      case 'PAYMENT':
        return AppColors.error;
      case 'REFUND':
      case 'EARNING':
        return AppColors.success;
      case 'WALLET_CREDIT':
        return AppColors.success;
      case 'WALLET_DEBIT':
        return AppColors.warning;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData _getTypeIcon() {
    switch (transaction.type) {
      case 'PAYMENT':
        return Icons.arrow_upward;
      case 'REFUND':
      case 'EARNING':
        return Icons.arrow_downward;
      case 'WALLET_CREDIT':
        return Icons.add_circle_outline;
      case 'WALLET_DEBIT':
        return Icons.remove_circle_outline;
      default:
        return Icons.currency_rupee;
    }
  }

  String _getTypeLabel() {
    switch (transaction.type) {
      case 'PAYMENT':
        return 'Payment';
      case 'REFUND':
        return 'Refund';
      case 'EARNING':
        return 'Earning';
      case 'WALLET_CREDIT':
        return 'Wallet Credit';
      case 'WALLET_DEBIT':
        return 'Wallet Debit';
      default:
        return transaction.type;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _getTypeColor();
    final isDebit = transaction.type == 'PAYMENT' || transaction.type == 'WALLET_DEBIT';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getTypeIcon(),
            color: color,
            size: 24,
          ),
        ),
        title: Text(
          transaction.description,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              _getTypeLabel(),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: color,
                  ),
            ),
            const SizedBox(height: 2),
            Text(
              AppDateUtils.formatDateTime(transaction.timestamp),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
          ],
        ),
        trailing: Text(
          '${isDebit ? '-' : '+'}₹${transaction.amount.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
