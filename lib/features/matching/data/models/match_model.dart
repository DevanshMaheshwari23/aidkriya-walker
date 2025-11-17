import '../../domain/entities/match_entity.dart';

class MatchModel extends MatchEntity {
  MatchModel({
    required String id,
    required String walkRequestId,
    required String walkerId,
    required String walkerName,
    required String walkerImage,
    required double walkerRating,
    required int totalWalks,
    required double distance,
    required String status,
    DateTime? matchedAt,
  }) : super(
          id: id,
          walkRequestId: walkRequestId,
          walkerId: walkerId,
          walkerName: walkerName,
          walkerImage: walkerImage,
          walkerRating: walkerRating,
          totalWalks: totalWalks,
          distance: distance,
          status: status,
          matchedAt: matchedAt,
        );

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] as String,
      walkRequestId: json['walk_request_id'] as String,
      walkerId: json['walker_id'] as String,
      walkerName: json['walker_name'] as String,
      walkerImage: json['walker_image'] as String,
      walkerRating: (json['walker_rating'] as num).toDouble(),
      totalWalks: json['total_walks'] as int,
      distance: (json['distance'] as num).toDouble(),
      status: json['status'] as String,
      matchedAt: json['matched_at'] != null
          ? DateTime.parse(json['matched_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'walk_request_id': walkRequestId,
      'walker_id': walkerId,
      'walker_name': walkerName,
      'walker_image': walkerImage,
      'walker_rating': walkerRating,
      'total_walks': totalWalks,
      'distance': distance,
      'status': status,
      'matched_at': matchedAt?.toIso8601String(),
    };
  }
}
