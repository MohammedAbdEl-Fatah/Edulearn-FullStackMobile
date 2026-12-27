import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();
  static ThemeData dateOfTheme(BuildContext context) =>
      Theme.of(context).copyWith(
        datePickerTheme: DatePickerThemeData(
          elevation: 2,

          backgroundColor: AppColors.backGroundWhite,
          // Dialog border and radius
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: AppColors.primaryDefault.withValues(alpha: 0.5),
              width: 1.5,
            ),
          ),
          // Header
          headerBackgroundColor: AppColors.primaryDefault,
          headerForegroundColor: AppColors.backGroundWhite,

          todayBorder: const BorderSide(
            color: AppColors.primaryDefault,
            width: 1.5,
          ),
          todayBackgroundColor: const WidgetStatePropertyAll(
            AppColors.backGroundWhite,
          ),
          todayForegroundColor: const WidgetStatePropertyAll(
            AppColors.primaryDefault,
          ),

          cancelButtonStyle: TextButton.styleFrom(
            foregroundColor: AppColors.errorDefault,
          ),

          confirmButtonStyle: TextButton.styleFrom(
            foregroundColor: AppColors.successDefault,
          ),

          // Selected date
          dayBackgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.primaryDefault;
            }
            return null;
          }),

          dayForegroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return AppColors.backGroundWhite;
            }
            return AppColors.textDark;
          }),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade50,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primaryDefault),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryDefault,
              width: 2,
            ),
          ),

          labelStyle: const TextStyle(color: AppColors.textDark),

          hintStyle: const TextStyle(color: AppColors.textMuted),
        ),
      );
}
