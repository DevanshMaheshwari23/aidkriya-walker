import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String userId;
  final String name;
  final String email;
  final String phone;
  final String role;
  final String? profileImage;
  final String? bio;
  final List<String>? images;
  final Map<String, dynamic>? preferences;
  final bool? isVerified;
  final double? rating;
  final int? totalWalks;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProfileEntity({
    required this.id,
    required this.userId,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.profileImage,
    this.bio,
    this.images,
    this.preferences,
    this.isVerified,
    this.rating,
    this.totalWalks,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        name,
        email,
        phone,
        role,
        profileImage,
        bio,
        images,
        preferences,
        isVerified,
        rating,
        totalWalks,
        createdAt,
        updatedAt,
      ];
}
