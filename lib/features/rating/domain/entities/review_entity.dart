import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String reviewerId;
  final String reviewerName;
  final String reviewerImage;
  final double rating;
  final String reviewText;
  final List<String>? tags;
  final DateTime createdAt;

  const ReviewEntity({
    required this.id,
    required this.reviewerId,
    required this.reviewerName,
    required this.reviewerImage,
    required this.rating,
    required this.reviewText,
    this.tags,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
        id,
        reviewerId,
        reviewerName,
        reviewerImage,
        rating,
        reviewText,
        tags,
        createdAt,
      ];
}
