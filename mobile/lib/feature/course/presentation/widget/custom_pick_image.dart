import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';

class CustomPickImage extends StatelessWidget {
  const CustomPickImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(
          Icons.add_photo_alternate,
          size: 48,
          color: AppColors.textGray,
        ),
        SizedBox(height: context.h(8)),
        Text(
          'Tap to select thumbnail',
          style: AppStyle.caption.copyWith(color: AppColors.textGray),
        ),
      ],
    );
  }
}
