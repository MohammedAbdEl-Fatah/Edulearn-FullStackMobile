import 'package:edulearn_mobile/feature/course/presentation/view/my_course_teacher.dart';
import 'package:flutter/material.dart';

class CourseScreen extends StatelessWidget {
  const CourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // return const Placeholder();
    // return SafeArea(child: SelectRoleCourse());
    return const SafeArea(child: MyCourseTeacher());
  }
}
