import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class FareBreakdownWidget extends StatelessWidget {
  final double totalAmount;
  final double platformCommission;
  final double walkerEarnings;
  final int durationMinutes;

  const FareBreakdownWidget({
    Key? key,
    required this.totalAmount,
    required this.platformCommission,
    required this.walkerEarnings,
    required this.durationMinutes,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Fare Breakdown',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            
            // Duration
            _FareItem(
              label: 'Walk Duration',
              value: '$durationMinutes minutes',
            ),
            const Divider(height: 24),
            
            // Base fare
            _FareItem(
              label: 'Base Fare',
              value: '₹${totalAmount.toStringAsFixed(2)}',
            ),
            const SizedBox(height: 12),
            
            // Platform commission
            _FareItem(
              label: 'Platform Commission (25%)',
              value: '₹${platformCommission.toStringAsFixed(2)}',
              valueColor: AppColors.info,
            ),
            const SizedBox(height: 12),
            
            // Walker earnings
            _FareItem(
              label: 'Walker Earnings',
              value: '₹${walkerEarnings.toStringAsFixed(2)}',
              valueColor: AppColors.success,
            ),
            const Divider(height: 24),
            
            // Total amount
            _FareItem(
              label: 'Total Amount',
              value: '₹${totalAmount.toStringAsFixed(2)}',
              isTotal: true,
            ),
            
            const SizedBox(height: 16),
            
            // Info message
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.info.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, color: AppColors.info, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      '25% of the fare goes to aidKRIYA Foundation to support wellness initiatives',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.info,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FareItem extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isTotal;

  const _FareItem({
    required this.label,
    required this.value,
    this.valueColor,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
                color: valueColor ?? (isTotal ? AppColors.primary : null),
                fontSize: isTotal ? 18 : null,
              ),
        ),
      ],
    );
  }
}
