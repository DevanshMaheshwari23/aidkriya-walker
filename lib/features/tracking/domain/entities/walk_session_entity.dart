import 'package:equatable/equatable.dart';
import 'location_entity.dart';

class WalkSessionEntity extends Equatable {
  final String id;
  final String walkRequestId;
  final String wandererId;
  final String walkerId;
  final DateTime startTime;
  final DateTime? endTime;
  final List<LocationEntity> route;
  final double? totalDistance; // in kilometers
  final int? durationMinutes;
  final String? status; // ACTIVE, COMPLETED, CANCELLED

  const WalkSessionEntity({
    required this.id,
    required this.walkRequestId,
    required this.wandererId,
    required this.walkerId,
    required this.startTime,
    this.endTime,
    required this.route,
    this.totalDistance,
    this.durationMinutes,
    this.status,
  });

  @override
  List<Object?> get props => [
        id,
        walkRequestId,
        wandererId,
        walkerId,
        startTime,
        endTime,
        route,
        totalDistance,
        durationMinutes,
        status,
      ];
}
