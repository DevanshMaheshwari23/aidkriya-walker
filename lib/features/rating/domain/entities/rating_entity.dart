import 'package:equatable/equatable.dart';

class RatingEntity extends Equatable {
  final String id;
  final String walkSessionId;
  final String reviewerId;
  final String reviewedUserId;
  final double rating;
  final String? reviewText;
  final List<String>? tags;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const RatingEntity({
    required this.id,
    required this.walkSessionId,
    required this.reviewerId,
    required this.reviewedUserId,
    required this.rating,
    this.reviewText,
    this.tags,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        walkSessionId,
        reviewerId,
        reviewedUserId,
        rating,
        reviewText,
        tags,
        createdAt,
        updatedAt,
      ];
}
