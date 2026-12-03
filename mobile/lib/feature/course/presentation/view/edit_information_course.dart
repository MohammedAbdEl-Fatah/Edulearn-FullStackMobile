import 'package:edulearn_mobile/feature/course/presentation/widget/custom_app_bar_course.dart';
import 'package:flutter/material.dart';

class EditInformationCourse extends StatelessWidget {
  const EditInformationCourse({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBarCourse(
        title: "Edit Information Course",
      ),
    );
  }
}
