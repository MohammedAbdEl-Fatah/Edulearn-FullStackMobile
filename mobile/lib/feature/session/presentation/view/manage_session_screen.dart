import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/theme/extension.dart';
import 'package:edulearn_mobile/core/widgets/button.dart';
import 'package:flutter/material.dart';

import '../widget/custom_add_session_from_sheet.dart';
import '../widget/custom_empty_session.dart';
import '../widget/custom_info_course_session.dart';

class ManageSessionScreen extends StatelessWidget {
  const ManageSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Session', style: AppStyle.h3SemiBold),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const .symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: .start,
            children: [
              const CustomInfoCourseSession(),
              //course session - empty - list
              SizedBox(height: context.h(16)),
              const Text('Course Session', style: AppStyle.h3SemiBold),
              //empty session
              SizedBox(height: context.h(16)),
              const CustomEmptySession(),

              //button add session
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const .only(bottom: 25),
        child: Button(
          title: "Add New Session",
          icon: Icons.add_circle_outline_outlined,
          onPressed: () {
            customAddSessionSheet(context);
          },
        ),
      ),
    );
  }
}
