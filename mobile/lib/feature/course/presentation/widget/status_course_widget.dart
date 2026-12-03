
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../domain/entity/status_course.dart';

class StatusCourseWidget extends StatelessWidget {
  const StatusCourseWidget({
    super.key,
    this.selectedLevel,
    required this.onChanged,
  });
  final StatusCourse? selectedLevel;
  final ValueChanged<StatusCourse> onChanged;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: StatusCourse.values.map((e) {
        final isSelected = selectedLevel == e;
        return InkWell(
          onTap: () => onChanged(e),
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
              e.displayName,
              style: AppStyle.body.copyWith(
                color: isSelected ? AppColors.backGround : AppColors.textGray,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
