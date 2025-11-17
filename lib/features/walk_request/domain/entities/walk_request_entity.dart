import 'package:equatable/equatable.dart';

class WalkRequestEntity extends Equatable {
  final String id;
  final String wandererId;
  final double latitude;
  final double longitude;
  final String address;
  final int durationMinutes;
  final String pace;
  final String conversationLevel;
  final List<String>? languages;
  final String? specialRequirements;
  final String? status; // PENDING, MATCHED, IN_PROGRESS, COMPLETED, CANCELLED
  final String? walkerId;
  final DateTime? scheduledFor;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const WalkRequestEntity({
    required this.id,
    required this.wandererId,
    required this.latitude,
    required this.longitude,
    required this.address,
    required this.durationMinutes,
    required this.pace,
    required this.conversationLevel,
    this.languages,
    this.specialRequirements,
    this.status,
    this.walkerId,
    this.scheduledFor,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        wandererId,
        latitude,
        longitude,
        address,
        durationMinutes,
        pace,
        conversationLevel,
        languages,
        specialRequirements,
        status,
        walkerId,
        scheduledFor,
        createdAt,
        updatedAt,
      ];
}
