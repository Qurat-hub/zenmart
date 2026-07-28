import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Square image-picker tile. Shows the existing network image, a locally
/// picked file pending upload, or an empty "tap to add" placeholder.
class ImagePickerField extends StatelessWidget {
  final String? existingImageUrl;
  final File? pickedFile;
  final bool isUploading;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final double size;

  const ImagePickerField({
    super.key,
    this.existingImageUrl,
    this.pickedFile,
    this.isUploading = false,
    required this.onTap,
    this.onRemove,
    this.size = 120,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hasImage = pickedFile != null ||
        (existingImageUrl != null && existingImageUrl!.isNotEmpty);

    return GestureDetector(
      onTap: isUploading ? null : onTap,
      child: Stack(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              color: isDark ? AppColors.cardDark : Colors.grey.shade100,
              border: Border.all(
                color: isDark ? AppColors.cardDark : Colors.grey.shade300,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppTheme.radiusSmall),
              child: isUploading
                  ? const Center(child: CircularProgressIndicator())
                  : hasImage
                      ? (pickedFile != null
                          ? Image.file(pickedFile!, fit: BoxFit.cover)
                          : CachedNetworkImage(
                              imageUrl: existingImageUrl!,
                              fit: BoxFit.cover,
                            ))
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.add_photo_alternate_outlined,
                                color: AppColors.primary, size: 32),
                            const SizedBox(height: 6),
                            Text(
                              'Add photo',
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondaryLight,
                              ),
                            ),
                          ],
                        ),
            ),
          ),
          if (hasImage && !isUploading && onRemove != null)
            Positioned(
              top: -6,
              right: -6,
              child: GestureDetector(
                onTap: onRemove,
                child: const CircleAvatar(
                  radius: 12,
                  backgroundColor: AppColors.error,
                  child: Icon(Icons.close, size: 14, color: Colors.white),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
