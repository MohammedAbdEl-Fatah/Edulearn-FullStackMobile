import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
/**
 * fatch all infomation of course and display it in a widget
 * @param courseName
 * @param courseState
 * @param courseSession
 * @param courseVideo
 * @param courseAssenment
 * @return Widget
 */
class CustomInfoCourseSession extends StatelessWidget {
  const CustomInfoCourseSession({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text('Course Name', style: AppStyle.h1),
        Container(
          padding: .symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: AppColors.successLight
          ),
          child: Text('Course State', style: AppStyle.smallSemiBold.copyWith(color: AppColors.successDark)),
        ),
        Text('0 session - 0 videos - 0 assenments', style: AppStyle.caption.copyWith(color: AppColors.textGray)),
      ],
    );
  }
}
