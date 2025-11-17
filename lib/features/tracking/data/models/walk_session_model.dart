import '../../domain/entities/walk_session_entity.dart';
import 'location_model.dart';

class WalkSessionModel extends WalkSessionEntity {
  WalkSessionModel({
    required String id,
    required String walkRequestId,
    required String wandererId,
    required String walkerId,
    required DateTime startTime,
    DateTime? endTime,
    required List<LocationModel> route,
    double? totalDistance,
    int? durationMinutes,
    String? status,
  }) : super(
          id: id,
          walkRequestId: walkRequestId,
          wandererId: wandererId,
          walkerId: walkerId,
          startTime: startTime,
          endTime: endTime,
          route: route,
          totalDistance: totalDistance,
          durationMinutes: durationMinutes,
          status: status,
        );

  factory WalkSessionModel.fromJson(Map<String, dynamic> json) {
    return WalkSessionModel(
      id: json['id'] as String,
      walkRequestId: json['walk_request_id'] as String,
      wandererId: json['wanderer_id'] as String,
      walkerId: json['walker_id'] as String,
      startTime: DateTime.parse(json['start_time']),
      endTime: json['end_time'] != null ? DateTime.parse(json['end_time']) : null,
      route: json['route'] != null
          ? (json['route'] as List).map((loc) => LocationModel.fromJson(loc)).toList()
          : [],
      totalDistance: json['total_distance'] != null
          ? (json['total_distance'] as num).toDouble()
          : null,
      durationMinutes: json['duration_minutes'] as int?,
      status: json['status'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'walk_request_id': walkRequestId,
      'wanderer_id': wandererId,
      'walker_id': walkerId,
      'start_time': startTime.toIso8601String(),
      'end_time': endTime?.toIso8601String(),
      'route': route.map((loc) => (loc as LocationModel).toJson()).toList(),
      'total_distance': totalDistance,
      'duration_minutes': durationMinutes,
      'status': status,
    };
  }
}
