import '../../domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  ReviewModel({
    required String id,
    required String reviewerId,
    required String reviewerName,
    required String reviewerImage,
    required double rating,
    required String reviewText,
    List<String>? tags,
    required DateTime createdAt,
  }) : super(
          id: id,
          reviewerId: reviewerId,
          reviewerName: reviewerName,
          reviewerImage: reviewerImage,
          rating: rating,
          reviewText: reviewText,
          tags: tags,
          createdAt: createdAt,
        );

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] as String,
      reviewerId: json['reviewer_id'] as String,
      reviewerName: json['reviewer_name'] as String,
      reviewerImage: json['reviewer_image'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewText: json['review_text'] as String,
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'reviewer_id': reviewerId,
      'reviewer_name': reviewerName,
      'reviewer_image': reviewerImage,
      'rating': rating,
      'review_text': reviewText,
      'tags': tags,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
