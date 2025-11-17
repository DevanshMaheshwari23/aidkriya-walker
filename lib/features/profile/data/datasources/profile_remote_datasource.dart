import 'dart:io';
import 'package:dio/dio.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/errors/exceptions.dart';
import '../models/profile_model.dart';
import '../models/verification_model.dart';

class ProfileRemoteDataSource {
  final DioClient _dioClient;
  final FirebaseStorage _storage;

  ProfileRemoteDataSource({
    required DioClient dioClient,
    required FirebaseStorage storage,
  })  : _dioClient = dioClient,
        _storage = storage;

  // Create profile
  Future<ProfileModel> createProfile(Map<String, dynamic> profileData) async {
    try {
      final response = await _dioClient.dio.post(
        '/profile/create',
        data: profileData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to create profile');
      }
    } catch (e) {
      throw ServerException('Error creating profile: $e');
    }
  }

  // Get profile by user ID
  Future<ProfileModel> getProfile(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/profile/$userId',
      );

      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch profile');
      }
    } catch (e) {
      throw ServerException('Error fetching profile: $e');
    }
  }

  // Update profile
  Future<ProfileModel> updateProfile(
    String profileId,
    Map<String, dynamic> updates,
  ) async {
    try {
      final response = await _dioClient.dio.put(
        '/profile/$profileId',
        data: updates,
      );

      if (response.statusCode == 200) {
        return ProfileModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to update profile');
      }
    } catch (e) {
      throw ServerException('Error updating profile: $e');
    }
  }

  // Upload profile image to Firebase Storage
  Future<String> uploadProfileImage(String userId, File imageFile) async {
    try {
      final fileName = 'profile_${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = _storage.ref().child('profiles/$userId/$fileName');

      // Upload file
      final uploadTask = await ref.putFile(
        imageFile,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      // Get download URL
      final downloadUrl = await uploadTask.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      throw ServerException('Error uploading image: $e');
    }
  }

  // Upload multiple images
  Future<List<String>> uploadMultipleImages(
    String userId,
    List<File> imageFiles,
  ) async {
    try {
      final List<String> imageUrls = [];

      for (int i = 0; i < imageFiles.length; i++) {
        final fileName = 'profile_${userId}_${DateTime.now().millisecondsSinceEpoch}_$i.jpg';
        final ref = _storage.ref().child('profiles/$userId/$fileName');

        final uploadTask = await ref.putFile(
          imageFiles[i],
          SettableMetadata(contentType: 'image/jpeg'),
        );

        final downloadUrl = await uploadTask.ref.getDownloadURL();
        imageUrls.add(downloadUrl);
      }

      return imageUrls;
    } catch (e) {
      throw ServerException('Error uploading images: $e');
    }
  }

  // Submit verification documents
  Future<VerificationModel> submitVerification(
    Map<String, dynamic> verificationData,
    File documentImage,
  ) async {
    try {
      // Upload document image first
      final userId = verificationData['user_id'];
      final fileName = 'verification_${userId}_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final ref = _storage.ref().child('verifications/$userId/$fileName');

      final uploadTask = await ref.putFile(
        documentImage,
        SettableMetadata(contentType: 'image/jpeg'),
      );

      final documentUrl = await uploadTask.ref.getDownloadURL();

      // Add document URL to verification data
      verificationData['document_image_url'] = documentUrl;

      // Submit verification
      final response = await _dioClient.dio.post(
        '/verification/submit',
        data: verificationData,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return VerificationModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to submit verification');
      }
    } catch (e) {
      throw ServerException('Error submitting verification: $e');
    }
  }

  // Get verification status
  Future<VerificationModel> getVerificationStatus(String userId) async {
    try {
      final response = await _dioClient.dio.get(
        '/verification/$userId',
      );

      if (response.statusCode == 200) {
        return VerificationModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to fetch verification status');
      }
    } catch (e) {
      throw ServerException('Error fetching verification: $e');
    }
  }
}
