import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ItemUploadingVideo extends StatelessWidget {
  final String videoName;
  final String uploadedSize;
  final String totalSize;
  final double progress;
  final String remainingTime;
  final VoidCallback? onCancel;

  const ItemUploadingVideo({
    super.key,
    required this.videoName,
    required this.uploadedSize,
    required this.totalSize,
    required this.progress,
    required this.remainingTime,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.primaryLight,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row: name of video - icon cancel
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    videoName,
                    style: AppStyle.bodySemiBold,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                IconButton(
                  onPressed: onCancel,
                  icon: const Icon(
                    Icons.close,
                    color: AppColors.errorDefault,
                    size: 20,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
            // const SizedBox(height: 4),
            // Uploading status
            const Text(
              "Uploading",
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            // Size info
            Text(
              "$uploadedSize of $totalSize",
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            // Linear progress indicator
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[300],
              valueColor: const AlwaysStoppedAnimation<Color>(
                AppColors.primaryDefault,
              ),
              minHeight: 4,
            ),
            const SizedBox(height: 8),
            // Row: percentage and remaining time
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "${(progress * 100).toInt()}%",
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  remainingTime,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
