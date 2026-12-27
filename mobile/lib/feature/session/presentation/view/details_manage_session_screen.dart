import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/widgets/button.dart';
import 'package:flutter/material.dart';

import '../../../assegnment/presentation/view/assegnment_screen.dart';
import '../../../video/presentation/view/video_screen.dart';
import '../widget/session_header.dart';
import '../widget/session_tab_bar.dart';

class DetailsManageSessionScreen extends StatelessWidget {
  const DetailsManageSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          title: const Text('Manage session', style: AppStyle.h3SemiBold),
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
          ],
        ),

        // Main content
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Session information
              const SessionHeader(),

              const SizedBox(height: 20),

              // Session features navigation
              const SessionTabBar(),

              const SizedBox(height: 12),

              // Feature content
              Expanded(
                child: TabBarView(
                  children: [const VideoScreen(), AssegnmentScreen()],
                ),
              ),
            ],
          ),
        ),

        // Fixed bottom action
        bottomNavigationBar: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            child: Button(title: 'Save session', onPressed: () {}),
          ),
        ),
      ),
    );
  }
}
