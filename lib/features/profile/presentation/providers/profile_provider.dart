import 'dart:io';
import 'package:flutter/material.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/entities/verification_entity.dart';
import '../../domain/usecases/create_profile_usecase.dart';
import '../../domain/usecases/update_profile_usecase.dart';
import '../../domain/usecases/get_profile_usecase.dart';
import '../../domain/usecases/upload_profile_image_usecase.dart';
import '../../domain/usecases/submit_verification_usecase.dart';

class ProfileProvider with ChangeNotifier {
  final CreateProfileUseCase createProfileUseCase;
  final UpdateProfileUseCase updateProfileUseCase;
  final GetProfileUseCase getProfileUseCase;
  final UploadProfileImageUseCase uploadProfileImageUseCase;
  final SubmitVerificationUseCase submitVerificationUseCase;

  ProfileProvider({
    required this.createProfileUseCase,
    required this.updateProfileUseCase,
    required this.getProfileUseCase,
    required this.uploadProfileImageUseCase,
    required this.submitVerificationUseCase,
  });

  // State variables
  ProfileEntity? _profile;
  VerificationEntity? _verification;
  bool _isLoading = false;
  String? _error;
  List<File> _selectedImages = [];
  File? _profileImage;

  // Getters
  ProfileEntity? get profile => _profile;
  VerificationEntity? get verification => _verification;
  bool get isLoading => _isLoading;
  String? get error => _error;
  List<File> get selectedImages => _selectedImages;
  File? get profileImage => _profileImage;

  // Set loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Set error
  void _setError(String? message) {
    _error = message;
    notifyListeners();
  }

  // Clear error
  void clearError() {
    _error = null;
    notifyListeners();
  }

  // Add selected image
  void addSelectedImage(File image) {
    if (_selectedImages.length < 5) {
      _selectedImages.add(image);
      notifyListeners();
    }
  }

  // Remove selected image
  void removeSelectedImage(int index) {
    _selectedImages.removeAt(index);
    notifyListeners();
  }

  // Set profile image
  void setProfileImage(File image) {
    _profileImage = image;
    notifyListeners();
  }

  // Create profile
  Future<bool> createProfile(Map<String, dynamic> profileData) async {
    _setLoading(true);
    _setError(null);

    final result = await createProfileUseCase.call(profileData);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (profile) {
        _profile = profile;
        _setLoading(false);
        return true;
      },
    );
  }

  // Get profile
  Future<bool> getProfile(String userId) async {
    _setLoading(true);
    _setError(null);

    final result = await getProfileUseCase.call(userId);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (profile) {
        _profile = profile;
        _setLoading(false);
        return true;
      },
    );
  }

  // Update profile
  Future<bool> updateProfile(
    String profileId,
    Map<String, dynamic> updates,
  ) async {
    _setLoading(true);
    _setError(null);

    final result = await updateProfileUseCase.call(profileId, updates);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (profile) {
        _profile = profile;
        _setLoading(false);
        return true;
      },
    );
  }

  // Upload profile image
  Future<String?> uploadProfileImage(String userId, File imageFile) async {
    _setLoading(true);
    _setError(null);

    final result = await uploadProfileImageUseCase.call(userId, imageFile);

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return null;
      },
      (imageUrl) {
        _setLoading(false);
        return imageUrl;
      },
    );
  }

  // Submit verification
  Future<bool> submitVerification(
    Map<String, dynamic> verificationData,
    File documentImage,
  ) async {
    _setLoading(true);
    _setError(null);

    final result = await submitVerificationUseCase.call(
      verificationData,
      documentImage,
    );

    return result.fold(
      (failure) {
        _setError(failure.message);
        _setLoading(false);
        return false;
      },
      (verification) {
        _verification = verification;
        _setLoading(false);
        return true;
      },
    );
  }

  // Clear profile
  void clearProfile() {
    _profile = null;
    _verification = null;
    _selectedImages.clear();
    _profileImage = null;
    _error = null;
    notifyListeners();
  }
}
