import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class CustomInfoFileAssignment extends StatelessWidget {
  const CustomInfoFileAssignment({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.backGroundWhite,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              spacing: context.w(12),
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.primaryLight,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.description_outlined,
                    color: AppColors.primaryDefault,
                  ),
                ),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text("name file", style: AppStyle.smallSemiBold),
                      Text.rich(
                        TextSpan(
                          style: AppStyle.small,
                          text: "pdf",
                          children: [
                            TextSpan(text: " - 2.5 MB"),
                            TextSpan(text: " uploaded Oct 8"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Delete file',
                  onPressed: () {},
                  icon: const Icon(
                    Icons.delete_outlined,
                    color: AppColors.errorDefault,
                  ),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0.5,
                backgroundColor: AppColors.backGroundWhite,
                foregroundColor: AppColors.primaryDefault,
                side: BorderSide(color: AppColors.textGray.withAlpha(50)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.repeat),
                  SizedBox(width: 8),
                  Text('Replace file', style: AppStyle.smallSemiBold),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
