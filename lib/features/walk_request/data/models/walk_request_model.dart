import '../../domain/entities/walk_request_entity.dart';

class WalkRequestModel extends WalkRequestEntity {
  WalkRequestModel({
    required String id,
    required String wandererId,
    required double latitude,
    required double longitude,
    required String address,
    required int durationMinutes,
    required String pace,
    required String conversationLevel,
    List<String>? languages,
    String? specialRequirements,
    String? status,
    String? walkerId,
    DateTime? scheduledFor,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super(
          id: id,
          wandererId: wandererId,
          latitude: latitude,
          longitude: longitude,
          address: address,
          durationMinutes: durationMinutes,
          pace: pace,
          conversationLevel: conversationLevel,
          languages: languages,
          specialRequirements: specialRequirements,
          status: status,
          walkerId: walkerId,
          scheduledFor: scheduledFor,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory WalkRequestModel.fromJson(Map<String, dynamic> json) {
    return WalkRequestModel(
      id: json['id'] as String,
      wandererId: json['wanderer_id'] as String,
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
      address: json['address'] as String,
      durationMinutes: json['duration_minutes'] as int,
      pace: json['pace'] as String,
      conversationLevel: json['conversation_level'] as String,
      languages: json['languages'] != null
          ? List<String>.from(json['languages'])
          : null,
      specialRequirements: json['special_requirements'] as String?,
      status: json['status'] as String?,
      walkerId: json['walker_id'] as String?,
      scheduledFor: json['scheduled_for'] != null
          ? DateTime.parse(json['scheduled_for'])
          : null,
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
      'wanderer_id': wandererId,
      'latitude': latitude,
      'longitude': longitude,
      'address': address,
      'duration_minutes': durationMinutes,
      'pace': pace,
      'conversation_level': conversationLevel,
      'languages': languages,
      'special_requirements': specialRequirements,
      'status': status,
      'walker_id': walkerId,
      'scheduled_for': scheduledFor?.toIso8601String(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
