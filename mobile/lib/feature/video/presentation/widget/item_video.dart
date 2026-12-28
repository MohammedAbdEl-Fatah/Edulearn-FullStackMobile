import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';

class ItemVideo extends StatelessWidget {
  const ItemVideo({super.key, required this.index, required this.onPressed});
  final int index;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.backGroundWhite,
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 12),
        child: Row(
          children: [
            Text(
              index.toString(),
              style: AppStyle.bodyBold.copyWith(
                color: AppColors.primaryDefault,
              ),
            ),
            SizedBox(width: context.w(12)),
            Column(
              spacing: context.h(3),
              children: [
                const Text("Video Title", style: AppStyle.captionSemiBold),
                Text(
                  "Video time",
                  style: AppStyle.smallSemiBold.copyWith(
                    color: AppColors.textGray,
                  ),
                ),
              ],
            ),
            const Spacer(),
            IconButton(
              onPressed: onPressed,
              icon: const Icon(
                Icons.delete_outline_rounded,
                color: AppColors.errorDefault,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
