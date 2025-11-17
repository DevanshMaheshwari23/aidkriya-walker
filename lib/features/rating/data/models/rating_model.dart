import '../../domain/entities/rating_entity.dart';

class RatingModel extends RatingEntity {
  RatingModel({
    required String id,
    required String walkSessionId,
    required String reviewerId,
    required String reviewedUserId,
    required double rating,
    String? reviewText,
    List<String>? tags,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super(
          id: id,
          walkSessionId: walkSessionId,
          reviewerId: reviewerId,
          reviewedUserId: reviewedUserId,
          rating: rating,
          reviewText: reviewText,
          tags: tags,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory RatingModel.fromJson(Map<String, dynamic> json) {
    return RatingModel(
      id: json['id'] as String,
      walkSessionId: json['walk_session_id'] as String,
      reviewerId: json['reviewer_id'] as String,
      reviewedUserId: json['reviewed_user_id'] as String,
      rating: (json['rating'] as num).toDouble(),
      reviewText: json['review_text'] as String?,
      tags: json['tags'] != null ? List<String>.from(json['tags']) : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'walk_session_id': walkSessionId,
      'reviewer_id': reviewerId,
      'reviewed_user_id': reviewedUserId,
      'rating': rating,
      'review_text': reviewText,
      'tags': tags,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
