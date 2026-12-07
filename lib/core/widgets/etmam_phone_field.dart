import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_picker_sheet.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// حقل الجوال: أيقونة الجوال، الرقم، وزر مفتاح الدولة (+966 ⌄) بالطرف التاني.
/// طول الرقم والفالديشن بيمشوا مع [country].
class EtmamPhoneField extends StatelessWidget {
  const EtmamPhoneField({
    required this.label,
    required this.controller,
    required this.country,
    required this.onCountryChanged,
    super.key,
    this.helper,
    this.textInputAction = TextInputAction.next,
  });

  final String label;
  final TextEditingController controller;
  final Country country;
  final ValueChanged<Country> onCountryChanged;
  final String? helper;
  final TextInputAction textInputAction;

  Future<void> _pickCountry(BuildContext context) async {
    final picked = await showCountryPicker(context, selected: country, title: label);
    if (picked != null) onCountryChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    return EtmamTextField(
      label: label,
      controller: controller,
      hint: country.phoneHint,
      helper: helper,
      helperColor: AppColors.secondary,
      iconAsset: AppIcons.phone,
      keyboardType: TextInputType.phone,
      textInputAction: textInputAction,
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.right,
      autofillHints: const [AutofillHints.telephoneNumberNational],
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(country.phoneLength),
      ],
      validator: Validators.phoneFor(country),
      suffix: Padding(
        padding: const EdgeInsetsDirectional.only(end: 13, start: 8),
        child: InkWell(
          onTap: () => _pickCountry(context),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.borderSubtle),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(country.dialCode, textDirection: TextDirection.ltr, style: AppTextStyles.bodySm),
                const SizedBox(width: 4),
                const AppIcon(AppIcons.chevronDown, size: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
