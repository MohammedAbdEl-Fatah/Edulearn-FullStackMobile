import 'package:flutter/material.dart';

import '../../../../core/theme/app_style.dart';

class CourseTextField extends StatelessWidget {
  const CourseTextField({
    super.key,
    required this.text,
    required this.controller,
    required this.decoration,
    this.validator,
  });

  final String text;
  final TextEditingController controller;
  final InputDecoration decoration;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(text, style: AppStyle.bodySemiBold),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          textInputAction: TextInputAction.next,
          decoration: decoration,
          validator: validator,
        ),
      ],
    );
  }
}
