import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';

class CustomTextfieldAssignment extends StatelessWidget {
  const CustomTextfieldAssignment({
    super.key,
    required this.title,
    required this.hintTitle,
  });
  final String title, hintTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        SizedBox(height: context.h(16)),
        Text(title, style: AppStyle.captionSemiBold),
        SizedBox(height: context.h(8)),
        TextField(
          decoration: InputDecoration(
            hintText: hintTitle,
            hintStyle: AppStyle.caption.copyWith(color: AppColors.textMuted),
            enabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(
                color: AppColors.textGray.withAlpha(60),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(
                color: AppColors.textGray.withAlpha(60),
                width: 1,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
