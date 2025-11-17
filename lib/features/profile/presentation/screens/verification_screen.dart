import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/services/storage_service.dart';
import '../providers/profile_provider.dart';
import '../widgets/verification_document_widget.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({Key? key}) : super(key: key);

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _documentNumberController = TextEditingController();
  
  String _selectedDocumentType = 'Aadhaar Card';
  File? _documentImage;

  final List<String> _documentTypes = [
    'Aadhaar Card',
    'PAN Card',
    'Driving License',
    'Passport',
  ];

  @override
  void dispose() {
    _documentNumberController.dispose();
    super.dispose();
  }

  Future<void> _submitVerification() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_documentImage == null) {
      _showSnackBar('Please upload document image');
      return;
    }

    final profileProvider = context.read<ProfileProvider>();
    final userId = StorageService.getUserId()!;

    final verificationData = {
      'user_id': userId,
      'document_type': _selectedDocumentType,
      'document_number': _documentNumberController.text.trim(),
    };

    final success = await profileProvider.submitVerification(
      verificationData,
      _documentImage!,
    );

    if (success) {
      _showSnackBar('Verification submitted successfully!');
      Navigator.pop(context);
    } else {
      _showSnackBar(
        profileProvider.error ?? 'Failed to submit verification',
      );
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
        title: const Text('Verification'),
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
                    // Info Card
                    Card(
                      color: AppColors.info.withOpacity(0.1),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            const Icon(Icons.info_outline, color: AppColors.info),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Upload a clear photo of your ID for verification. This helps keep our community safe.',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Document Type Selector
                    Text(
                      'Document Type',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: _selectedDocumentType,
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                      items: _documentTypes.map((type) {
                        return DropdownMenuItem(
                          value: type,
                          child: Text(type),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedDocumentType = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 16),

                    // Document Number
                    TextFormField(
                      controller: _documentNumberController,
                      decoration: const InputDecoration(
                        labelText: 'Document Number',
                        hintText: 'Enter document number',
                        prefixIcon: Icon(Icons.numbers),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Document number is required';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 24),

                    // Document Image Upload
                    VerificationDocumentWidget(
                      documentType: _selectedDocumentType,
                      onDocumentSelected: (file) {
                        setState(() {
                          _documentImage = file;
                        });
                      },
                      initialDocument: _documentImage,
                    ),
                    const SizedBox(height: 32),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: profileProvider.isLoading
                            ? null
                            : _submitVerification,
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
                            : const Text('Submit for Verification'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
