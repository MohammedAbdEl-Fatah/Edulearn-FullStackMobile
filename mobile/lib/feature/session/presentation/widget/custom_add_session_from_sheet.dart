import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';
import '../../../../core/widgets/button.dart';

Future<Widget> customAddSessionSheet(BuildContext context) async {
  return await showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.backGround,
    elevation: 1,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    sheetAnimationStyle: const AnimationStyle(
      curve: Curves.easeInOut,
      duration: Duration(milliseconds: 300),
    ),
    builder: (context) {
      return Padding(
        padding: const .symmetric(horizontal: 16, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: .start,
          children: [
            const Text("Add session", style: AppStyle.h2SemiBold),
            Text(
              "Sessions group the videos and assignments of your course.",
              style: AppStyle.caption.copyWith(color: AppColors.textGray),
            ),
            SizedBox(height: context.h(12)),
            const Text("Session title", style: AppStyle.captionSemiBold),
            TextField(
              cursorColor: AppColors.primaryDefault,
              decoration: InputDecoration(
                hintText: "e.g. Introduction to Course",
                hintStyle: AppStyle.caption.copyWith(
                  color: AppColors.textMuted,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.5),
                  borderSide: BorderSide(
                    color: AppColors.textGray.withAlpha(120),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.5),
                  borderSide: BorderSide(
                    color: AppColors.textGray.withAlpha(120),
                  ),
                ),
              ),
            ),
            SizedBox(height: context.h(16)),
            Button(title: "Create session", onPressed: () {}),
          ],
        ),
      );
    },
  );
}
