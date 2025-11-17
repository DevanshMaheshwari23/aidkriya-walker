import 'package:hive/hive.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/profile_model.dart';

class ProfileLocalDataSource {
  final Box _box;

  ProfileLocalDataSource(this._box);

  // Cache profile
  Future<void> cacheProfile(ProfileModel profile) async {
    try {
      await _box.put('cached_profile', profile.toJson());
    } catch (e) {
      throw CacheException('Failed to cache profile: $e');
    }
  }

  // Get cached profile
  ProfileModel? getCachedProfile() {
    try {
      final profileData = _box.get('cached_profile');
      if (profileData != null) {
        return ProfileModel.fromJson(Map<String, dynamic>.from(profileData));
      }
      return null;
    } catch (e) {
      throw CacheException('Failed to get cached profile: $e');
    }
  }

  // Clear cache
  Future<void> clearCache() async {
    try {
      await _box.delete('cached_profile');
    } catch (e) {
      throw CacheException('Failed to clear cache: $e');
    }
  }
}
