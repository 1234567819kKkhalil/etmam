import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:flutter/material.dart';

/// كرت «القطاع المختار» مع زر «تغيير». إذا ما في اختيار بيظهر بشكل فاضي ([placeholder]).
class EtmamSelectionCard extends StatelessWidget {
  const EtmamSelectionCard({
    required this.caption,
    required this.iconAsset,
    required this.onTap,
    required this.changeLabel,
    required this.placeholder,
    super.key,
    this.value,
    this.hasError = false,
  });

  final String caption;
  final String? value;
  final String iconAsset;
  final VoidCallback onTap;
  final String changeLabel;
  final String placeholder;
  final bool hasError;

  bool get _selected => value != null && value!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: _selected ? '$caption: $value' : placeholder,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          constraints: const BoxConstraints(minHeight: 66),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hasError ? AppColors.error : (_selected ? AppColors.primary : AppColors.borderSubtle),
              width: _selected || hasError ? 1.2 : 1,
            ),
            boxShadow: _selected
                ? [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ]
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: _selected ? AppColors.primaryGradient : null,
                  color: _selected ? null : AppColors.surfaceSoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: AppIcon(iconAsset, size: 22, color: _selected ? AppColors.white : AppColors.primary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _selected
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(caption, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textTertiary)),
                          const SizedBox(height: 2),
                          Text(
                            value!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      )
                    : Text(placeholder, style: AppTextStyles.bodySm.copyWith(color: AppColors.textTertiary)),
              ),
              const SizedBox(width: 10),
              Container(
                height: 26,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      changeLabel,
                      style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(width: 4),
                    const AppIcon(AppIcons.chevronDown, size: 12, color: AppColors.primary),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
