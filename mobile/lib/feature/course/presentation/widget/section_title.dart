import 'package:edulearn_mobile/core/theme/app_style.dart' show AppStyle;
import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(title, style: AppStyle.h3SemiBold);
  }
}
