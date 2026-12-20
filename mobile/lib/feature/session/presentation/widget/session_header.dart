// Session information
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
//todo while integrating this widget, make sure to pass the session title and session number as parameters
class SessionHeader extends StatelessWidget {
  const SessionHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: 'Design Foundations',
                style: AppStyle.body.copyWith(color: AppColors.primaryDefault),
              ),
              TextSpan(
                text: ' · SESSION 01',
                style: AppStyle.body.copyWith(color: AppColors.primaryDefault),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text('Seeing like a designer', style: AppStyle.h1),
      ],
    );
  }
}
