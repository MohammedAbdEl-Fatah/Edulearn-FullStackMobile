import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_style.dart';

class CustomUploadItem extends StatelessWidget {
  const CustomUploadItem({super.key, required this.onTap, required this.text});
  final VoidCallback onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0.1,
        color: AppColors.backGroundWhite,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            mainAxisAlignment: .center,
            spacing: context.h(8),
            children: [
              Icon(
                Icons.upload,
                color: AppColors.primaryDefault.withAlpha(200),
              ),
              Text(
                text,
                style: AppStyle.captionSemiBold.copyWith(
                  color: AppColors.primaryDefault,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
