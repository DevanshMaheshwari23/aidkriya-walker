import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/review_entity.dart';
import 'star_rating_widget.dart';

class ReviewCard extends StatelessWidget {
  final ReviewEntity review;
  final VoidCallback? onReport;

  const ReviewCard({
    Key? key,
    required this.review,
    this.onReport,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reviewer info
            Row(
              children: [
                // Profile image
                CircleAvatar(
                  radius: 24,
                  backgroundImage: CachedNetworkImageProvider(
                    review.reviewerImage,
                  ),
                ),
                const SizedBox(width: 12),
                
                // Name and date
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        review.reviewerName,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        AppDateUtils.getRelativeTime(review.createdAt),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                      ),
                    ],
                  ),
                ),
                
                // Report button
                if (onReport != null)
                  IconButton(
                    icon: const Icon(Icons.more_vert),
                    onPressed: onReport,
                    iconSize: 20,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            
            // Rating stars
            StarRatingWidget(
              initialRating: review.rating,
              onRatingChanged: (_) {},
              isEditable: false,
              size: 20,
            ),
            const SizedBox(height: 12),
            
            // Review text
            if (review.reviewText.isNotEmpty)
              Text(
                review.reviewText,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            
            // Tags
            if (review.tags != null && review.tags!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: review.tags!.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      tag,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
