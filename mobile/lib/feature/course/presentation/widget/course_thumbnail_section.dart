import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';

class CourseThumbnailSection extends StatelessWidget {
  const CourseThumbnailSection({
    super.key,
    required this.thumbnailImage,
    required this.existingThumbnailUrl,
    required this.onTap,
  });

  final File? thumbnailImage;
  final String existingThumbnailUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final height = context.h(150);
    final width = MediaQuery.sizeOf(context).width;
    final cacheWidth = (width * MediaQuery.devicePixelRatioOf(context)).round();

    Widget content;

    if (existingThumbnailUrl.isNotEmpty) {
      content = Stack(
        children: [
          Image.network(
            existingThumbnailUrl,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            cacheWidth: cacheWidth,
            loadingBuilder: (context, child, progress) => progress == null
                ? child
                : const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
            errorBuilder: (_, _, _) => const _ThumbnailPlaceholder(),
          ),
          Positioned(
            bottom: 5,
            left: context.w(240),
            right: 10,
            child: ElevatedButton(
              onPressed: onTap,
              child: const Text('Replace'),
            ),
          ),
        ],
      );
    } else {
      content = const _ThumbnailPlaceholder();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Course Thumbnail", style: AppStyle.bodySemiBold),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: height,
            width: double.infinity,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            decoration: BoxDecoration(
              color: AppColors.textGray.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),
            child: content,
          ),
        ),
      ],
    );
  }
}

class _ThumbnailPlaceholder extends StatelessWidget {
  const _ThumbnailPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.add_photo_alternate_outlined,
            size: 48,
            color: AppColors.textGray,
          ),
          const SizedBox(height: 8),
          Text(
            "Tap to add thumbnail",
            style: AppStyle.body.copyWith(color: AppColors.textGray),
          ),
        ],
      ),
    );
  }
}
