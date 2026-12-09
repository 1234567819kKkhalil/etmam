import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_sizes.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// قائمة اختيار بنفس شكل `EtmamTextField` (الدولة، المدينة...).
class EtmamDropdownField<T> extends StatelessWidget {
  const EtmamDropdownField({
    required this.label,
    required this.items,
    required this.itemLabel,
    required this.onChanged,
    super.key,
    this.value,
    this.hint,
    this.validator,
  });

  final String label;
  final List<T> items;
  final String Function(T item) itemLabel;
  final ValueChanged<T?>? onChanged;
  final T? value;
  final String? hint;
  final FormFieldValidator<T>? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySm),
        const SizedBox(height: AppSizes.xs),
        DropdownButtonFormField<T>(
          // لما القيمة تتغيّر من برا (مثلاً تغيير الدولة بيفضّي المدينة) بنعيد بناء الحقل
          key: ValueKey<Object?>(value),
          initialValue: value,
          items: [
            for (final item in items)
              DropdownMenuItem<T>(
                value: item,
                child: Text(itemLabel(item), overflow: TextOverflow.ellipsis),
              ),
          ],
          onChanged: onChanged,
          validator: validator,
          isExpanded: true,
          hint: hint == null
              ? null
              : Text(hint!, style: AppTextStyles.bodySm.copyWith(color: AppColors.textPlaceholder)),
          style: AppTextStyles.bodySm,
          icon: const AppIcon(AppIcons.chevronDown, size: 16),
          borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          dropdownColor: AppColors.white,
          menuMaxHeight: 360,
        ),
      ],
    );
  }
}
