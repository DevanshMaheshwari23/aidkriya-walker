import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/services/storage_service.dart';
import '../../../../core/constants/storage_constants.dart';
import '../../../../core/constants/app_constants.dart';
import '../providers/profile_provider.dart';
import '../widgets/profile_image_picker.dart';
import '../widgets/multiple_images_picker.dart';

class ProfileSetupScreen extends StatefulWidget {
  final String userRole; // WALKER or WANDERER

  const ProfileSetupScreen({
    Key? key,
    required this.userRole,
  }) : super(key: key);

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _ageController = TextEditingController();
  
  File? _profileImage;
  List<File> _additionalImages = [];
  
  // Walker/Wanderer preferences
  String? _selectedPace;
  String? _selectedConversationLevel;
  List<String> _selectedLanguages = [];
  
  final List<String> _availableLanguages = [
    'English',
    'Hindi',
    'Bengali',
    'Tamil',
    'Telugu',
    'Marathi',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  Future<void> _submitProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_profileImage == null) {
      _showSnackBar('Please select a profile image');
      return;
    }

    final profileProvider = context.read<ProfileProvider>();
    final userId = StorageService.getUserId()!;

    // Upload profile image first
    final profileImageUrl = await profileProvider.uploadProfileImage(
      userId,
      _profileImage!,
    );

    if (profileImageUrl == null) {
      _showSnackBar('Failed to upload profile image');
      return;
    }

    // Prepare profile data
    final profileData = {
      'user_id': userId,
      'name': _nameController.text.trim(),
      'bio': _bioController.text.trim(),
      'age': int.parse(_ageController.text.trim()),
      'role': widget.userRole,
      'profile_image': profileImageUrl,
      'preferences': {
        'pace': _selectedPace,
        'conversation_level': _selectedConversationLevel,
        'languages': _selectedLanguages,
      },
    };

    // Create profile
    final success = await profileProvider.createProfile(profileData);

    if (success) {
      _showSnackBar('Profile created successfully!');
      // Navigate to home screen
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      _showSnackBar(profileProvider.error ?? 'Failed to create profile');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = context.watch<ProfileProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Setup Your Profile'),
        elevation: 0,
      ),
      body: profileProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Image Picker
                    Center(
                      child: ProfileImagePicker(
                        initialImage: _profileImage,
                        onImageSelected: (image) {
                          setState(() {
                            _profileImage = image;
                          });
                        },
                        size: 120,
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Name Field
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        hintText: 'Enter your full name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: Validators.validateName,
                    ),
                    const SizedBox(height: 16),

                    // Age Field
                    TextFormField(
                      controller: _ageController,
                      decoration: const InputDecoration(
                        labelText: 'Age',
                        hintText: 'Enter your age',
                        prefixIcon: Icon(Icons.cake_outlined),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Age is required';
                        }
                        final age = int.tryParse(value);
                        if (age == null || age < 18 || age > 100) {
                          return 'Please enter a valid age (18-100)';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),

                    // Bio Field
                    TextFormField(
                      controller: _bioController,
                      decoration: const InputDecoration(
                        labelText: 'Bio',
                        hintText: 'Tell us about yourself',
                        prefixIcon: Icon(Icons.description_outlined),
                      ),
                      maxLines: 3,
                      maxLength: 200,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Bio is required';
                        }
                        if (value.length < 20) {
                          return 'Bio must be at least 20 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Walking Preferences Section
                    Text(
                      'Walking Preferences',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),

                    // Pace Selector
                    Text(
                      'Preferred Pace',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: AppConstants.walkPaces.map((pace) {
                        return ChoiceChip(
                          label: Text(pace),
                          selected: _selectedPace == pace,
                          onSelected: (selected) {
                            setState(() {
                              _selectedPace = selected ? pace : null;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Conversation Level Selector
                    Text(
                      'Conversation Level',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: AppConstants.conversationLevels.map((level) {
                        return ChoiceChip(
                          label: Text(level),
                          selected: _selectedConversationLevel == level,
                          onSelected: (selected) {
                            setState(() {
                              _selectedConversationLevel = selected ? level : null;
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 16),

                    // Language Selector
                    Text(
                      'Languages',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _availableLanguages.map((language) {
                        return FilterChip(
                          label: Text(language),
                          selected: _selectedLanguages.contains(language),
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedLanguages.add(language);
                              } else {
                                _selectedLanguages.remove(language);
                              }
                            });
                          },
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),

                    // Additional Images
                    MultipleImagesPicker(
                      selectedImages: _additionalImages,
                      onImageAdded: (image) {
                        setState(() {
                          _additionalImages.add(image);
                        });
                      },
                      onImageRemoved: (index) {
                        setState(() {
                          _additionalImages.removeAt(index);
                        });
                      },
                      maxImages: AppConstants.maxProfileImages,
                    ),
                    const SizedBox(height: 32),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: profileProvider.isLoading
                            ? null
                            : _submitProfile,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                        child: profileProvider.isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Create Profile'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
