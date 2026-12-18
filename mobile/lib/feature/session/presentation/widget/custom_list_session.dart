import 'package:flutter/material.dart';

import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import 'custom_information_session.dart';
import 'custom_manage_session.dart';

class CustomListSession extends StatelessWidget {
  const CustomListSession({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder: (context, index) {
        return Card(
          elevation: 0.4,
          color: AppColors.backGroundWhite,
          child: Column(
            children: [
              CustomInformationSession(index: index),

              CustomManageSession(
                onPressed: () {
                  Navigator.pushNamed(context, RouterName.detailsManageSession);
                  //go to screen
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
