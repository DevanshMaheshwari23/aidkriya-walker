import 'package:equatable/equatable.dart';

class MatchEntity extends Equatable {
  final String id;
  final String walkRequestId;
  final String walkerId;
  final String walkerName;
  final String walkerImage;
  final double walkerRating;
  final int totalWalks;
  final double distance; // in km
  final String status; // PENDING, ACCEPTED, REJECTED
  final DateTime? matchedAt;

  const MatchEntity({
    required this.id,
    required this.walkRequestId,
    required this.walkerId,
    required this.walkerName,
    required this.walkerImage,
    required this.walkerRating,
    required this.totalWalks,
    required this.distance,
    required this.status,
    this.matchedAt,
  });

  @override
  List<Object?> get props => [
        id,
        walkRequestId,
        walkerId,
        walkerName,
        walkerImage,
        walkerRating,
        totalWalks,
        distance,
        status,
        matchedAt,
      ];
}
