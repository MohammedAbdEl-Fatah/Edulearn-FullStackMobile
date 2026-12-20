// Session tabs
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';

//todo while integrating this widget, make sure to pass the tab numbers as parameters
class SessionTabBar extends StatelessWidget {
  const SessionTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
      isScrollable: true,
      dividerColor: Colors.transparent,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: BoxDecoration(
        color: AppColors.primaryDefault,
        borderRadius: BorderRadius.circular(30),
      ),
      labelColor: Colors.white,
      unselectedLabelColor: AppColors.textDark,
      labelStyle: AppStyle.bodyBold,
      unselectedLabelStyle: AppStyle.body,
      labelPadding: const EdgeInsets.symmetric(horizontal: 16),
      tabAlignment: .start,
      tabs: const [
        Tab(text: 'Videos (3)'),
        Tab(text: 'Assignment files (1)'),
      ],
    );
  }
}
