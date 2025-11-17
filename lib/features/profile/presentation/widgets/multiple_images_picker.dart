import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/constants/app_constants.dart';

class MultipleImagesPicker extends StatefulWidget {
  final List<File> selectedImages;
  final Function(File) onImageAdded;
  final Function(int) onImageRemoved;
  final int maxImages;

  const MultipleImagesPicker({
    Key? key,
    required this.selectedImages,
    required this.onImageAdded,
    required this.onImageRemoved,
    this.maxImages = 5,
  }) : super(key: key);

  @override
  State<MultipleImagesPicker> createState() => _MultipleImagesPickerState();
}

class _MultipleImagesPickerState extends State<MultipleImagesPicker> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    if (widget.selectedImages.length >= widget.maxImages) {
      _showSnackBar('Maximum ${widget.maxImages} images allowed');
      return;
    }

    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1080,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (pickedFile != null) {
        widget.onImageAdded(File(pickedFile.path));
      }
    } catch (e) {
      _showSnackBar('Error picking image: $e');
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
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Additional Photos',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              '${widget.selectedImages.length}/${widget.maxImages}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 100,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              // Add image button
              if (widget.selectedImages.length < widget.maxImages)
                GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    width: 100,
                    height: 100,
                    margin: const EdgeInsets.only(right: 12),
                    decoration: BoxDecoration(
                      color: AppColors.divider,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: const Icon(
                      Icons.add_photo_alternate,
                      color: AppColors.primary,
                      size: 40,
                    ),
                  ),
                ),

              // Display selected images
              ...widget.selectedImages.asMap().entries.map((entry) {
                final index = entry.key;
                final image = entry.value;

                return Stack(
                  children: [
                    Container(
                      width: 100,
                      height: 100,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        image: DecorationImage(
                          image: FileImage(image),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Positioned(
                      top: 4,
                      right: 16,
                      child: GestureDetector(
                        onTap: () => widget.onImageRemoved(index),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: AppColors.error,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ],
          ),
        ),
      ],
    );
  }
}
