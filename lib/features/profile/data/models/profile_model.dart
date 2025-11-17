import '../../domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  ProfileModel({
    required String id,
    required String userId,
    required String name,
    required String email,
    required String phone,
    required String role,
    String? profileImage,
    String? bio,
    List<String>? images,
    Map<String, dynamic>? preferences,
    bool? isVerified,
    double? rating,
    int? totalWalks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super(
          id: id,
          userId: userId,
          name: name,
          email: email,
          phone: phone,
          role: role,
          profileImage: profileImage,
          bio: bio,
          images: images,
          preferences: preferences,
          isVerified: isVerified,
          rating: rating,
          totalWalks: totalWalks,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  // From JSON
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      role: json['role'] as String,
      profileImage: json['profile_image'] as String?,
      bio: json['bio'] as String?,
      images: json['images'] != null 
          ? List<String>.from(json['images']) 
          : null,
      preferences: json['preferences'] as Map<String, dynamic>?,
      isVerified: json['is_verified'] as bool?,
      rating: json['rating'] != null 
          ? (json['rating'] as num).toDouble() 
          : null,
      totalWalks: json['total_walks'] as int?,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : null,
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : null,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
      'profile_image': profileImage,
      'bio': bio,
      'images': images,
      'preferences': preferences,
      'is_verified': isVerified,
      'rating': rating,
      'total_walks': totalWalks,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // Copy with method for updates
  ProfileModel copyWith({
    String? id,
    String? userId,
    String? name,
    String? email,
    String? phone,
    String? role,
    String? profileImage,
    String? bio,
    List<String>? images,
    Map<String, dynamic>? preferences,
    bool? isVerified,
    double? rating,
    int? totalWalks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      role: role ?? this.role,
      profileImage: profileImage ?? this.profileImage,
      bio: bio ?? this.bio,
      images: images ?? this.images,
      preferences: preferences ?? this.preferences,
      isVerified: isVerified ?? this.isVerified,
      rating: rating ?? this.rating,
      totalWalks: totalWalks ?? this.totalWalks,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
