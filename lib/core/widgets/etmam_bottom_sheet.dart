import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// النافذة السفلية بستايل فيجما: زوايا 28، مقبض فوق، عنوان بنفسجي ووصف رمادي.
Future<T?> showEtmamBottomSheet<T>(
  BuildContext context, {
  required String title,
  required Widget child,
  String? subtitle,
  Widget? footer,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.textPrimary.withValues(alpha: 0.5),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    // فيجما: Move in 0.3s ease-out
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: (context) => ConstrainedBox(
      constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.88),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 10, 16, 16 + MediaQuery.paddingOf(context).bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(color: AppColors.borderSubtle, borderRadius: BorderRadius.circular(3)),
              ),
            ),
            const SizedBox(height: 14),
            Text(title, style: AppTextStyles.h3.copyWith(color: AppColors.primary)),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Text(subtitle, style: AppTextStyles.captionMedium.copyWith(color: AppColors.textTertiary)),
            ],
            const SizedBox(height: 14),
            Flexible(child: SingleChildScrollView(child: child)),
            if (footer != null) ...[const SizedBox(height: 14), footer],
          ],
        ),
      ),
    ),
  );
}
