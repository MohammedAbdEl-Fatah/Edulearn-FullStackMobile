import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import 'custom_add_session_from_sheet.dart';

class CustomEmptySession extends StatelessWidget {
  const CustomEmptySession({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 10,
      children: [
        //icon add session
        GestureDetector(
          onTap: () {
            customAddSessionSheet(context);
          },
          child: Container(
            padding: const .symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(100),
            ),
            child: const Icon(
              Icons.add_outlined,
              color: AppColors.primaryDefault,
              size: 48,
            ),
          ),
        ),
        //title empty session
        const Text("No sessions yet", style: AppStyle.h3SemiBold),
        //description empty session
        Text(
          "Sessions organize your videos and assignments. Add your first session to start building this course.",
          style: AppStyle.caption.copyWith(color: AppColors.textGray),
          textAlign: .center,
        ),
      ],
    );
  }
}
