import 'dart:io';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/dashed_border.dart';
import 'package:flutter/material.dart';

/// مربع رفع منقّط برتقالي (شعار الشركة، صورة السجل).
/// إذا [imagePath] موجود بتظهر الصورة بالدائرة بدل الأيقونة.
class EtmamUploadBox extends StatelessWidget {
  const EtmamUploadBox({
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
    this.iconAsset = AppIcons.building,
    this.imagePath,
    this.hasError = false,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final String iconAsset;
  final String? imagePath;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final accent = hasError ? AppColors.error : AppColors.secondary;

    return Semantics(
      button: true,
      label: title,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: DashedBorder(
          color: accent.withValues(alpha: 0.55),
          child: Container(
            constraints: const BoxConstraints(minHeight: 75),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: accent.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  alignment: Alignment.center,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                    border: Border.all(color: accent.withValues(alpha: 0.4)),
                  ),
                  child: imagePath != null
                      ? Image.file(File(imagePath!), width: 44, height: 44, fit: BoxFit.cover)
                      : AppIcon(iconAsset, size: 20, color: accent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppTextStyles.bodySm.copyWith(color: accent, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 3),
                      Text(subtitle, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textTertiary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// كرت ملف مرفوع (اسم الملف، النوع والحجم، وزر حذف).
class EtmamFileCard extends StatelessWidget {
  const EtmamFileCard({required this.name, required this.meta, required this.onRemove, super.key});

  final String name;
  final String meta;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: AppColors.secondarySoft, borderRadius: BorderRadius.circular(12)),
            child: const AppIcon(AppIcons.file, size: 20, color: AppColors.secondary),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(meta, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textTertiary)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Semantics(
            button: true,
            label: MaterialLocalizations.of(context).deleteButtonTooltip,
            child: InkResponse(
              onTap: onRemove,
              radius: 18,
              child: Container(
                width: 28,
                height: 28,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.x, size: 12, color: AppColors.textTertiary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
