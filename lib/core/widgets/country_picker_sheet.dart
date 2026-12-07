import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:flutter/material.dart';

/// نافذة اختيار الدولة (مفتاح الجوال). بترجع الدولة المختارة أو null.
Future<Country?> showCountryPicker(BuildContext context, {required Country selected, required String title}) {
  return showEtmamBottomSheet<Country>(
    context,
    title: title,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final country in Country.values)
          ListTile(
            onTap: () => Navigator.of(context).pop(country),
            leading: Text(country.flag, style: const TextStyle(fontSize: 24)),
            title: Text(country.nameAr, style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w500)),
            subtitle: Text(
              country.dialCode,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.start,
              style: AppTextStyles.caption,
            ),
            trailing: country == selected ? const AppIcon(AppIcons.check, size: 20, color: AppColors.primary) : null,
          ),
      ],
    ),
  );
}
