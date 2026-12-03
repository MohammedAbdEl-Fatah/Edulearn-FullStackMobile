import 'package:cached_network_image/cached_network_image.dart';
import 'package:edulearn_mobile/feature/course/domain/entity/status_course.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/extension.dart';

class ItemCourseWidget extends StatelessWidget {
  const ItemCourseWidget({
    super.key,
    required this.courseName,
    required this.studentCount,
    required this.lessonCount,
    required this.price,
    required this.status,
    required this.image,
  });

  final String courseName;
  final int studentCount;
  final int lessonCount;
  final double price;
  final String status;
  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.backGround,
        boxShadow: [
          BoxShadow(
            color: AppColors.textDark.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: AppColors.textGray.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: image,
                  width: context.w(80),
                  height: context.h(80),
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) {
                    return Container(
                      width: context.w(80),
                      height: context.h(80),
                      color: AppColors.textGray.withValues(alpha: 0.1),
                      child: const Icon(Icons.image_not_supported_outlined),
                    );
                  },
                ),
              ),

              SizedBox(width: context.w(8)),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: context.h(8)),

                    Text(
                      courseName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyle.captionSemiBold,
                    ),

                    SizedBox(height: context.h(8)),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color:status == StatusCourse.published.name ? AppColors.successLight : AppColors.textGray.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        status,
                        style: AppStyle.smallSemiBold.copyWith(
                          color:status == StatusCourse.published.name ? AppColors.successDark : AppColors.textGray,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: context.h(12)),

          Row(
            children: [
              Text(
                "$studentCount Students",
                style: AppStyle.body.copyWith(color: AppColors.textGray),
              ),

              const Spacer(),

              Text(
                "$lessonCount Lessons",
                style: AppStyle.small.copyWith(color: AppColors.textGray),
              ),

              SizedBox(width: context.w(12)),

              Text(
                "\$${price.toStringAsFixed(0)}",
                style: AppStyle.small.copyWith(color: AppColors.textGray),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
