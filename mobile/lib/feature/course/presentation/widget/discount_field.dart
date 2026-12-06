import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';

class DiscountField extends StatelessWidget {
  const DiscountField({
    super.key,
    required this.priceController,
    required this.discountController,
    required this.hasDiscount,
    required this.decoration,
    required this.validation,
  });

  final TextEditingController priceController;
  final TextEditingController discountController;
  final ValueNotifier<bool> hasDiscount;
  final InputDecoration decoration;
  final String? Function(String?)? validation;
  static final _moneyFormatter = FilteringTextInputFormatter.allow(
    RegExp(r'^\d*\.?\d{0,2}'),
  );

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: hasDiscount,
      builder: (context, enabled, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Add discount", style: AppStyle.body),
                Switch(
                  value: enabled,
                  onChanged: (v) => hasDiscount.value = v,
                  activeThumbColor: AppColors.primaryDefault,
                ),
              ],
            ),
            if (enabled) ...[
              const SizedBox(height: 4),
              TextFormField(
                controller: discountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [_moneyFormatter],
                decoration: decoration,
                validator: validation,
              ),
            ],
          ],
        );
      },
    );
  }
}
