import 'package:edulearn_mobile/core/router/app_router.dart';
import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

import '../../../../core/theme/app_colors.dart';
import 'item_coures_widget.dart';

class SlidableItemCourseWidget extends StatelessWidget {
  const SlidableItemCourseWidget({
    super.key,
    required this.courseId,
    required this.onEdit,
    required this.onDelete,
    required this.courseName,
    required this.studentCount,
    required this.lessonCount,
    required this.price,
    required this.status,
    required this.image,
  });
  final String courseId;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final String courseName;
  final int studentCount;
  final int lessonCount;
  final double price;
  final String status;
  final String image;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.backGround,
          title: const Text("Delete Course", style: AppStyle.h2),
          content: Text.rich(
            TextSpan(
              text: "Are you sure you want to delete ",
              children: [
                TextSpan(text: courseName, style: AppStyle.captionSemiBold),
                const TextSpan(text: "?"),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(
                "Cancel",
                style: AppStyle.body.copyWith(color: AppColors.successDefault),
              ),
            ),

            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: Text(
                "Delete",
                style: AppStyle.body.copyWith(color: AppColors.errorDefault),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      onDelete();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
      key: ValueKey(courseId),
      startActionPane: ActionPane(
        motion: const BehindMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => onEdit(),
            backgroundColor: AppColors.primaryDefault,
            foregroundColor: Colors.white,
            borderRadius: BorderRadius.circular(12),
            icon: Icons.edit,
            label: 'Edit',
          ),
        ],
      ),

      endActionPane: ActionPane(
        motion: const StretchMotion(),
        extentRatio: 0.25,
        children: [
          SlidableAction(
            onPressed: (_) => _confirmDelete(context),
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            borderRadius: BorderRadius.circular(12),
            icon: Icons.delete,
            label: 'Delete',
          ),
        ],
      ),
      child: GestureDetector(
        onTap: () {
          Navigator.pushNamed(context, RouterName.manageCourseFromSession);
        },
        child: ItemCourseWidget(
          courseName: courseName,
          studentCount: studentCount,
          lessonCount: lessonCount,
          price: price,
          status: status,
          image: image,
        ),
      ),
    );
  }
}
