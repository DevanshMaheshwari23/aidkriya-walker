import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_colors.dart';

class VerificationDocumentWidget extends StatefulWidget {
  final String documentType;
  final Function(File) onDocumentSelected;
  final File? initialDocument;

  const VerificationDocumentWidget({
    Key? key,
    required this.documentType,
    required this.onDocumentSelected,
    this.initialDocument,
  }) : super(key: key);

  @override
  State<VerificationDocumentWidget> createState() =>
      _VerificationDocumentWidgetState();
}

class _VerificationDocumentWidgetState
    extends State<VerificationDocumentWidget> {
  File? _documentImage;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _documentImage = widget.initialDocument;
  }

  Future<void> _pickDocument() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );

      if (pickedFile != null) {
        setState(() {
          _documentImage = File(pickedFile.path);
        });
        widget.onDocumentSelected(_documentImage!);
      }
    } catch (e) {
      _showSnackBar('Error picking document: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.documentType,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: _pickDocument,
          child: Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider, width: 2),
            ),
            child: _documentImage == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.upload_file,
                        size: 60,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Upload ${widget.documentType}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  )
                : Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.file(
                          _documentImage!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
