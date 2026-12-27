import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';

class CustomManageSession extends StatelessWidget {
  const CustomManageSession({super.key, required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: Row(
        children: [
          //Manages session =>add video or assignment
          GestureDetector(
            onTap: onPressed,
            child: Row(
              children: [
                const Icon(
                  Icons.horizontal_split_outlined,
                  color: AppColors.primaryDefault,
                ),
                SizedBox(width: context.w(4)),
                Text(
                  "Manage session",
                  style: AppStyle.captionSemiBold.copyWith(
                    color: AppColors.primaryDefault,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          //edit session
          IconButton(
            onPressed: () {
              //navigate to edit session
            },
            icon: const Icon(
              Icons.edit_outlined,
              color: AppColors.primaryDefault,
              size: 32,
            ),
          ),
          //delete session
          IconButton(
            onPressed: () {
              //show sheet to confirm delete
            },
            icon: const Icon(
              Icons.delete_outline_outlined,
              color: AppColors.errorDefault,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }
}
