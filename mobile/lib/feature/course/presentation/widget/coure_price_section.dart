import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_style.dart';
import 'discount_field.dart';
import 'free_until_feild.dart';

class CoursePriceSection extends StatelessWidget {
  const CoursePriceSection({
    super.key,
    required this.priceController,
    required this.discountController,
    required this.isFree,
    required this.hasDiscount,
    required this.freeUntil,
    required this.onPickFreeUntil,
    required this.decorationTextField,
    required this.validationTextField,
    required this.decorationDiscount,
   required this.validationDiscount,
  });

  final TextEditingController priceController;
  final TextEditingController discountController;
  final ValueNotifier<bool> isFree;
  final ValueNotifier<bool> hasDiscount;
  final ValueNotifier<DateTime?> freeUntil;
  final VoidCallback onPickFreeUntil;
  final InputDecoration decorationTextField, decorationDiscount;
  final String? Function(String?)? validationTextField, validationDiscount;

  static final _moneyFormatter = FilteringTextInputFormatter.allow(
    RegExp(r'^\d*\.?\d{0,2}'),
  );

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isFree,
      builder: (context, free, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Main Price", style: AppStyle.bodySemiBold),
                Row(
                  children: [
                    Checkbox(
                      value: free,
                      onChanged: (v) => isFree.value = v ?? false,
                      activeColor: AppColors.primaryDefault,
                    ),
                    const Text("Free", style: AppStyle.body),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: priceController,
              enabled: !free,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [_moneyFormatter],
              decoration: decorationTextField,
              validator: validationTextField,
            ),
            const SizedBox(height: 12),
            if (free)
              FreeUntilField(freeUntil: freeUntil, onPick: onPickFreeUntil)
            else
              DiscountField(
                priceController: priceController,
                discountController: discountController,
                hasDiscount: hasDiscount,
                decoration: decorationDiscount,
                validation: validationDiscount,
              ),
          ],
        );
      },
    );
  }
}
