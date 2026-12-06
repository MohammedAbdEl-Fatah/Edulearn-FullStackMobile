import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';

class FreeUntilField extends StatelessWidget {
  const FreeUntilField({
    super.key,
    required this.freeUntil,
    required this.onPick,
  });

  final ValueNotifier<DateTime?> freeUntil;
  final VoidCallback onPick;

  String _formatDate(DateTime d) => "${d.day}/${d.month}/${d.year}";

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<DateTime?>(
      valueListenable: freeUntil,
      builder: (context, date, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Free until", style: AppStyle.body),
            const SizedBox(height: 8),
            InkWell(
              onTap: onPick,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: AppColors.backGround,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.event_outlined,
                      size: 20,
                      color: AppColors.textGray,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        date == null ? "Select deadline" : _formatDate(date),
                        style: AppStyle.body.copyWith(
                          color: date == null ? AppColors.textGray : null,
                        ),
                      ),
                    ),
                    if (date != null)
                      GestureDetector(
                        onTap: () => freeUntil.value = null,
                        child: const Icon(
                          Icons.close,
                          size: 20,
                          color: AppColors.textGray,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
