import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/extension.dart';

class CustomDateFieldAssignment extends StatefulWidget {
  const CustomDateFieldAssignment({super.key});

  @override
  State<CustomDateFieldAssignment> createState() =>
      _CustomDateFieldAssignmentState();
}

class _CustomDateFieldAssignmentState extends State<CustomDateFieldAssignment> {
  DateTime? selectedDate;
  final TextEditingController dateController = TextEditingController();

  @override
  void dispose() {
    dateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(data: AppTheme.dateOfTheme(context), child: child!);
      },
    );
    if (picked != null && mounted) {
      setState(() {
        selectedDate = picked;
        dateController.text = "${picked.day}/${picked.month}/${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: context.h(16)),
        const Text("Due date", style: AppStyle.captionSemiBold),
        SizedBox(height: context.h(8)),
        TextField(
          controller: dateController,
          readOnly: true,
          onTap: () => _selectDate(context),
          decoration: InputDecoration(
            hintText: "Select due date",
            hintStyle: AppStyle.caption.copyWith(color: AppColors.textMuted),
            enabledBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(
                color: AppColors.textGray.withAlpha(60),
                width: 1,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: const BorderRadius.all(Radius.circular(10)),
              borderSide: BorderSide(
                color: AppColors.textGray.withAlpha(60),
                width: 1,
              ),
            ),
            suffixIcon: const Icon(Icons.calendar_today, size: 20),
          ),
        ),
      ],
    );
  }
}
