import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class RatingBarWidget extends StatelessWidget {
  final int starCount;
  final int totalCount;
  final double averageRating;

  const RatingBarWidget({
    Key? key,
    required this.starCount,
    required this.totalCount,
    required this.averageRating,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = totalCount > 0 ? (starCount / totalCount) : 0.0;

    return Row(
      children: [
        // Star count
        SizedBox(
          width: 30,
          child: Row(
            children: [
              Text(
                '$starCount',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.star,
                size: 16,
                color: AppColors.warning,
              ),
            ],
          ),
        ),
        
        const SizedBox(width: 12),
        
        // Progress bar
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentage,
              minHeight: 8,
              backgroundColor: AppColors.divider,
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.warning,
              ),
            ),
          ),
        ),
        
        const SizedBox(width: 12),
        
        // Count
        SizedBox(
          width: 30,
          child: Text(
            totalCount.toString(),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }
}
