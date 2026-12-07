import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// عنوان قسم بالرئيسية («الأقسام»، «سوم ينتهي قريباً»...) و«عرض الكل» بالطرف التاني.
class HomeSectionHeader extends StatelessWidget {
  const HomeSectionHeader({required this.title, super.key, this.onSeeAll, this.seeAllColor = AppColors.primary});

  final String title;
  final VoidCallback? onSeeAll;

  /// «عرض الكل» بنفسجي بالسوم وبرتقالي بكل المشاريع (مثل فيجما).
  final Color seeAllColor;

  @override
  Widget build(BuildContext context) {
    final isOrange = seeAllColor != AppColors.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(child: Text(title, style: AppTextStyles.bodyLg.copyWith(height: 1.2))),
          if (onSeeAll != null)
            InkWell(
              onTap: onSeeAll,
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                child: Text(
                  context.l10n.seeAll,
                  style: AppTextStyles.caption.copyWith(
                    color: seeAllColor,
                    fontSize: isOrange ? 11.5 : 12,
                    fontWeight: isOrange ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
