
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../domain/entity/course_level.dart';

class CourseLevelSelector extends StatelessWidget {
  const CourseLevelSelector({
    super.key,
    required this.selectedLevel,
    required this.onChanged,
  });

  final CourseLevel? selectedLevel;
  final ValueChanged<CourseLevel> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: CourseLevel.values.map((level) {
        final isSelected = selectedLevel == level;

        return InkWell(
          onTap: () => onChanged(level),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.primaryDefault
                  : AppColors.textGray.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? AppColors.primaryDefault
                    : AppColors.backGround,
              ),
            ),
            child: Text(
              level.displayName,
              style: AppStyle.body.copyWith(
                color: isSelected
                    ? AppColors.backGround
                    : AppColors.textGray,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
