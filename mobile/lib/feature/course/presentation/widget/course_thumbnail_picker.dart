import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/extension.dart';
import 'custom_pick_image.dart';
import 'custom_show_image.dart';

class CourseThumbnailPicker extends StatelessWidget {
  const CourseThumbnailPicker({
    super.key,
    required this.image,
    required this.onTap,
  });

  final File? image;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: context.h(150),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.textGray.withValues(alpha: 0.2),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.backGround),
        ),
        child: image != null
            ? CustomShowImage(thumbnailImage: image)
            : const CustomPickImage(),
      ),
    );
  }
}
