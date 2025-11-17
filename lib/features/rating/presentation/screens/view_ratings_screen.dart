import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../providers/rating_provider.dart';
import '../widgets/star_rating_widget.dart';
import '../widgets/rating_bar_widget.dart';
import '../widgets/review_card.dart';

class ViewRatingsScreen extends StatefulWidget {
  final String userId;
  final String userName;

  const ViewRatingsScreen({
    Key? key,
    required this.userId,
    required this.userName,
  }) : super(key: key);

  @override
  State<ViewRatingsScreen> createState() => _ViewRatingsScreenState();
}

class _ViewRatingsScreenState extends State<ViewRatingsScreen> {
  @override
  void initState() {
    super.initState();
    _fetchRatings();
  }

  Future<void> _fetchRatings() async {
    final provider = context.read<RatingProvider>();
    await Future.wait([
      provider.fetchAverageRating(widget.userId),
      provider.fetchUserRatings(widget.userId),
    ]);
  }

  void _showReportDialog(String ratingId) {
    final reasons = [
      'Inappropriate content',
      'Spam',
      'Harassment',
      'False information',
      'Other',
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Report Review'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: reasons.map((reason) {
            return ListTile(
              title: Text(reason),
              onTap: () async {
                Navigator.pop(context);
                await _reportReview(ratingId, reason);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  Future<void> _reportReview(String ratingId, String reason) async {
    final provider = context.read<RatingProvider>();
    final success = await provider.reportReview(ratingId, reason);

    if (success) {
      _showSnackBar('Review reported successfully');
    } else {
      _showSnackBar(provider.error ?? 'Failed to report review');
    }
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
        title: Text('${widget.userName}\'s Reviews'),
        elevation: 0,
      ),
      body: Consumer<RatingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 16),
                  Text(provider.error!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _fetchRatings,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _fetchRatings,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  // Rating summary
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.primary,
                          AppColors.primary.withOpacity(0.8),
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          provider.averageRating.toStringAsFixed(1),
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 8),
                        StarRatingWidget(
                          initialRating: provider.averageRating,
                          onRatingChanged: (_) {},
                          isEditable: false,
                          size: 24,
                          activeColor: Colors.white,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${provider.totalRatings} ratings',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Colors.white70,
                              ),
                        ),
                      ],
                    ),
                  ),

                  // Rating distribution
                  if (provider.ratingDistribution.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Rating Breakdown',
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 16),
                          ...List.generate(5, (index) {
                            final starCount = 5 - index;
                            final count = provider.ratingDistribution[starCount] ?? 0;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: RatingBarWidget(
                                starCount: starCount,
                                totalCount: count,
                                averageRating: provider.averageRating,
                              ),
                            );
                          }),
                        ],
                      ),
                    ),

                  const Divider(height: 1),

                  // Reviews list
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reviews',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 16),
                        
                        if (provider.userReviews.isEmpty)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Column(
                                children: [
                                  const Icon(
                                    Icons.rate_review_outlined,
                                    size: 64,
                                    color: AppColors.textSecondary,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'No reviews yet',
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          ...provider.userReviews.map((review) {
                            return ReviewCard(
                              review: review,
                              onReport: () => _showReportDialog(review.id),
                            );
                          }).toList(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
