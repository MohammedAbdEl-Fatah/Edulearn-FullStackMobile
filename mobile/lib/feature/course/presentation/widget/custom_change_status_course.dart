import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../domain/entity/course_list_item_entity.dart';
import '../../domain/entity/status_course.dart';

class CustomChangeStatusCourse extends StatelessWidget {
  const CustomChangeStatusCourse({super.key, required this.course});

  final CourseListItemEntity course;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Card(
        color: AppColors.backGround,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const .all(6.5),
                    decoration: BoxDecoration(
                      color: course.statusCourse == StatusCourse.published.value
                          ? AppColors.successLight
                          : AppColors.textGray.withAlpha(50),
                      borderRadius: BorderRadius.circular(12.5),
                    ),
                    child: Text(
                      course.statusCourse == StatusCourse.published.value
                          ? "Published"
                          : "Draft",
                      style: AppStyle.bodySemiBold.copyWith(
                        color:
                            course.statusCourse == StatusCourse.published.value
                            ? AppColors.successDefault
                            : AppColors.textGray,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 8, left: 10),
                    child: Text(
                      course.statusCourse == StatusCourse.published.value
                          ? "Visible to students"
                          : "Not visible to students",
                      style: AppStyle.captionSemiBold.copyWith(
                        color: AppColors.textGray,
                      ),
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.backGround,
                  foregroundColor: AppColors.primaryDefault,
                  elevation: 0.1,
                ),
                onPressed: () {},
                child: Text(
                  "Change",
                  style: AppStyle.bodySemiBold.copyWith(
                    color: AppColors.primaryDefault,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
