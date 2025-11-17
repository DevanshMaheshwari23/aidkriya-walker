import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/services/storage_service.dart';
import '../providers/walk_request_provider.dart';
import '../widgets/location_picker_widget.dart';
import '../widgets/duration_selector.dart';
import '../widgets/preference_chips.dart';

class CreateWalkRequestScreen extends StatefulWidget {
  const CreateWalkRequestScreen({Key? key}) : super(key: key);

  @override
  State<CreateWalkRequestScreen> createState() =>
      _CreateWalkRequestScreenState();
}

class _CreateWalkRequestScreenState extends State<CreateWalkRequestScreen> {
  final _specialRequirementsController = TextEditingController();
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
    _specialRequirementsController.dispose();
    super.dispose();
  }

  Future<void> _submitRequest() async {
    final provider = context.read<WalkRequestProvider>();

    if (provider.selectedLocation == null) {
      _showSnackBar('Please select a location');
      return;
    }

    if (provider.selectedLanguages.isEmpty) {
      _showSnackBar('Please select at least one language');
      return;
    }

    provider.setSpecialRequirements(_specialRequirementsController.text);

    final userId = StorageService.getUserId()!;
    final success = await provider.createWalkRequest(userId);

    if (success) {
      _showSnackBar('Walk request created successfully!');
      // Navigate to finding walker screen
      Navigator.pushReplacementNamed(
        context,
        '/finding-walker',
        arguments: provider.currentRequest,
      );
    } else {
      _showSnackBar(provider.error ?? 'Failed to create walk request');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WalkRequestProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Request a Walk'),
        elevation: 0,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Location Section
                  Text(
                    'Where do you want to walk?',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LocationPickerWidget(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.divider),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: AppColors.primary,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  provider.selectedAddress ?? 'Select Location',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                if (provider.selectedLocation != null)
                                  Text(
                                    'Tap to change',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(color: AppColors.textSecondary),
                                  ),
                              ],
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Duration Selector
                  DurationSelector(
                    selectedDuration: provider.selectedDuration,
                    onDurationSelected: (duration) {
                      provider.setDuration(duration);
                    },
                  ),
                  const SizedBox(height: 24),

                  // Pace Selector
                  PreferenceChips(
                    title: 'Walking Pace',
                    icon: Icons.directions_walk,
                    options: AppConstants.walkPaces,
                    selectedOption: provider.selectedPace,
                    onOptionSelected: (pace) {
                      provider.setPace(pace);
                    },
                  ),
                  const SizedBox(height: 24),

                  // Conversation Level
                  PreferenceChips(
                    title: 'Conversation Level',
                    icon: Icons.chat_bubble_outline,
                    options: AppConstants.conversationLevels,
                    selectedOption: provider.selectedConversationLevel,
                    onOptionSelected: (level) {
                      provider.setConversationLevel(level);
                    },
                  ),
                  const SizedBox(height: 24),

                  // Languages
                  Text(
                    'Languages',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _availableLanguages.map((language) {
                      final isSelected =
                          provider.selectedLanguages.contains(language);
                      return FilterChip(
                        label: Text(language),
                        selected: isSelected,
                        onSelected: (selected) {
                          final currentLanguages =
                              List<String>.from(provider.selectedLanguages);
                          if (selected) {
                            currentLanguages.add(language);
                          } else {
                            currentLanguages.remove(language);
                          }
                          provider.setLanguages(currentLanguages);
                        },
                        selectedColor: AppColors.primary,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : AppColors.textPrimary,
                        ),
                        backgroundColor: AppColors.surface,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Special Requirements
                  Text(
                    'Special Requirements (Optional)',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _specialRequirementsController,
                    decoration: const InputDecoration(
                      hintText: 'Any specific needs or preferences...',
                      prefixIcon: Icon(Icons.notes),
                    ),
                    maxLines: 3,
                    maxLength: 200,
                  ),
                  const SizedBox(height: 32),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: provider.isLoading ? null : _submitRequest,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: provider.isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text('Find a Walker'),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
