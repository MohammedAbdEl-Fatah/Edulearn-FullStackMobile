import 'package:edulearn_mobile/core/theme/app_style.dart';
import 'package:edulearn_mobile/core/widgets/button.dart';
import 'package:flutter/material.dart';

class DetailsManageSessionScreen extends StatelessWidget {
  const DetailsManageSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: const Text("Manage session", style: AppStyle.h3SemiBold),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.more_horiz)),
        ],
      ),
      body: const Column(
        children: [
          //name- course  / number of session
          //name- session
          //tap bar => video / assignment
          //screen of tab bar from feature video or assignment
        ],
      ),
      floatingActionButton: Padding(
        padding: const .only(left: 25),
        child: Button(title: "Save Session", onPressed: () {}),
      ),
    );
  }
}
