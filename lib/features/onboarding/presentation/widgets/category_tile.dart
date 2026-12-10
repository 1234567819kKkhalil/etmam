import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// كرت قسم بالواجهة الافتتاحية: خلفية بيضا شفافة 10% وإطار 16%، ومربع أيقونة أبيض.
class CategoryTile extends StatelessWidget {
  const CategoryTile({required this.label, required this.iconAsset, required this.onTap, super.key});

  final String label;
  final String iconAsset;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white.withValues(alpha: 0.10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: AppColors.white.withValues(alpha: 0.16)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: AppColors.white.withValues(alpha: 0.08),
        child: SizedBox(
          height: 122,
          child: Column(
            children: [
              const SizedBox(height: 16),
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
                child: AppIcon(iconAsset, size: 26, color: AppColors.primary),
              ),
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  label,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.labelMd.copyWith(color: AppColors.white, height: 1.25),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
