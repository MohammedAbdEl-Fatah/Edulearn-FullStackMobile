
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';

class CustomInformationSession extends StatelessWidget {
  const CustomInformationSession({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //number session
        Container(
          margin: const .symmetric(horizontal: 12, vertical: 8),
          padding: const .symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: AppColors.primaryLight,
            borderRadius: BorderRadius.circular(12.5),
          ),
          child: Text(
            (index + 1).toString().padLeft(2, '0'),
            style: AppStyle.smallBold.copyWith(color: AppColors.primaryDefault),
          ),
        ),
        //name of session
        // count of video and assignment
        Column(
          crossAxisAlignment: .start,
          children: [
            const Text(
              "Seeing like a designer",
              style: AppStyle.captionSemiBold,
            ),
            Text.rich(
              TextSpan(
                text: "2 videos, ",
                style: AppStyle.small.copyWith(color: AppColors.textGray),
                children: [
                  TextSpan(
                    text: "3 assignments",
                    style: AppStyle.small.copyWith(color: AppColors.textGray),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
