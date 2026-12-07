import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// غلاف لأي حقل مش نصي (أزرار اختيار، رفع ملف، قطاع...):
/// عنوان فوق، الحقل، وتحته يا ملاحظة رمادية يا رسالة خطأ حمرا.
/// [validate] بيتنادى وقت Form.validate().
/// استعمل [builder] بدل [child] إذا الحقل لازم يتلوّن وقت الخطأ.
class EtmamFieldShell extends StatelessWidget {
  const EtmamFieldShell({
    required this.label,
    super.key,
    this.child,
    this.builder,
    this.helper,
    this.helperColor,
    this.validate,
  }) : assert(child != null || builder != null, 'Pass child or builder');

  final String label;
  final Widget? child;
  final Widget Function({required bool hasError})? builder;
  final String? helper;
  final Color? helperColor;
  final String? Function()? validate;

  @override
  Widget build(BuildContext context) {
    return FormField<void>(
      validator: (_) => validate?.call(),
      builder: (state) {
        final error = state.errorText;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.labelMd),
            const SizedBox(height: AppSizes.xs),
            builder?.call(hasError: state.hasError) ?? child!,
            if (error != null || helper != null) ...[
              const SizedBox(height: 6),
              Text(
                error ?? helper!,
                style: AppTextStyles.tinyMedium.copyWith(
                  color: error != null ? AppColors.error : (helperColor ?? AppColors.textTertiary),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
