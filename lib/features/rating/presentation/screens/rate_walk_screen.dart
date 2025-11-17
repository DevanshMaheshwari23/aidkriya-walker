import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../providers/rating_provider.dart';
import '../widgets/star_rating_widget.dart';
import '../widgets/rating_tags_widget.dart';

class RateWalkScreen extends StatefulWidget {
  final String walkSessionId;
  final String walkerOrWandererId;
  final String walkerOrWandererName;
  final bool isRatingWalker; // true if rating walker, false if rating wanderer

  const RateWalkScreen({
    Key? key,
    required this.walkSessionId,
    required this.walkerOrWandererId,
    required this.walkerOrWandererName,
    this.isRatingWalker = true,
  }) : super(key: key);

  @override
  State<RateWalkScreen> createState() => _RateWalkScreenState();
}

class _RateWalkScreenState extends State<RateWalkScreen> {
  final _reviewController = TextEditingController();
  
  final List<String> _walkerTags = [
    'Friendly',
    'Punctual',
    'Good Pace',
    'Great Conversation',
    'Professional',
    'Safe',
  ];
  
  final List<String> _wandererTags = [
    'Respectful',
    'On Time',
    'Good Company',
    'Easy to Walk With',
  ];

  @override
  void initState() {
    super.initState();
    final provider = context.read<RatingProvider>();
    provider.resetRatingInput();
  }

  Future<void> _submitRating() async {
    final provider = context.read<RatingProvider>();
    
    if (provider.selectedRating == 0.0) {
      _showSnackBar('Please select a rating');
      return;
    }

    final reviewerId = StorageService.getUserId()!;
    
    provider.setReviewText(_reviewController.text);
    
    final success = await provider.submitRating(
      walkSessionId: widget.walkSessionId,
      reviewerId: reviewerId,
      reviewedUserId: widget.walkerOrWandererId,
    );

    if (success) {
      _showSnackBar('Thank you for your feedback!');
      Navigator.pushNamedAndRemoveUntil(
        context,
        '/home',
        (route) => false,
      );
    } else {
      _showSnackBar(provider.error ?? 'Failed to submit rating');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rate Your Walk'),
        elevation: 0,
      ),
      body: Consumer<RatingProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final tags = widget.isRatingWalker ? _walkerTags : _wandererTags;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Center(
                  child: Column(
                    children: [
                      const Icon(
                        Icons.star_border,
                        size: 80,
                        color: AppColors.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'How was your walk with',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.walkerOrWandererName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Star rating
                Center(
                  child: StarRatingWidget(
                    initialRating: provider.selectedRating,
                    onRatingChanged: (rating) {
                      provider.setRating(rating);
                    },
                    size: 50,
                  ),
                ),
                
                if (provider.selectedRating > 0) ...[
                  const SizedBox(height: 12),
                  Center(
                    child: Text(
                      _getRatingLabel(provider.selectedRating),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ],
                const SizedBox(height: 32),

                // Quick feedback tags
                RatingTagsWidget(
                  availableTags: tags,
                  selectedTags: provider.selectedTags,
                  onTagToggled: (tag) {
                    provider.toggleTag(tag);
                  },
                ),
                const SizedBox(height: 24),

                // Review text
                Text(
                  'Write a Review (Optional)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _reviewController,
                  decoration: const InputDecoration(
                    hintText: 'Share your experience...',
                    alignLabelWithHint: true,
                  ),
                  maxLines: 5,
                  maxLength: 500,
                  textCapitalization: TextCapitalization.sentences,
                ),
                const SizedBox(height: 32),

                // Submit button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: provider.isLoading ? null : _submitRating,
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
                        : const Text('Submit Rating'),
                  ),
                ),
                const SizedBox(height: 16),

                // Skip button
                Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        '/home',
                        (route) => false,
                      );
                    },
                    child: const Text('Skip for Now'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _getRatingLabel(double rating) {
    if (rating >= 4.5) return 'Excellent!';
    if (rating >= 3.5) return 'Good';
    if (rating >= 2.5) return 'Average';
    if (rating >= 1.5) return 'Below Average';
    return 'Poor';
  }
}
