import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// نوع تمويل («تمويل رواتب»): بنفسجي فاتح بإطار. صغير بالكرت (30) وكبير بالملف (34).
class FinancingTypeChip extends StatelessWidget {
  const FinancingTypeChip(this.label, {super.key, this.large = false});

  final String label;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: large ? 34 : 30,
      padding: EdgeInsets.symmetric(horizontal: large ? 12 : 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primarySoft,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE1D4F3)),
      ),
      child: Text(
        label,
        style: (large ? AppTextStyles.bodySm : AppTextStyles.caption).copyWith(
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
          height: 1.2,
        ),
      ),
    );
  }
}
