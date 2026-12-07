import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/presentation/widgets/financier_avatar.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_labels.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_type_chip.dart';
import 'package:flutter/material.dart';

/// كرت ممول بالقائمة (فيجما F01/F02): الصورة والتوثيق، الاسم والجهة، شارة النوع،
/// نبذة، أنواع التمويل، و«تفاصيل المعلن ←».
class FinancierCard extends StatelessWidget {
  const FinancierCard({required this.financier, required this.onOpen, super.key});

  final Financier financier;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.borderCard),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  FinancierAvatar(financier: financier, size: 48),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 2),
                        Text(
                          financier.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodyLg.copyWith(
                            color: AppColors.primaryInk,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          financier.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.caption.copyWith(color: AppColors.textTertiary, height: 1.2),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  _Tag(label: financier.tagLabel(l10n)),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                financier.adText,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.caption.copyWith(color: const Color(0xFF4F4665), height: 1.35),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [for (final type in financier.financingTypes.take(3)) FinancingTypeChip(type)],
              ),
              const SizedBox(height: 11),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Material(
                  color: AppColors.primaryDeep,
                  shape: const StadiumBorder(),
                  child: InkWell(
                    onTap: onOpen,
                    customBorder: const StadiumBorder(),
                    child: Padding(
                      padding: const EdgeInsetsDirectional.only(start: 16, end: 12, top: 8, bottom: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.advertiserDetails,
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w500,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const AppIcon(AppIcons.arrowNext, size: 14, color: AppColors.white),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// «بنك» / «شركة» / «شركات» البرتقالية الفاتحة.
class _Tag extends StatelessWidget {
  const _Tag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 64),
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.secondarySoft, borderRadius: BorderRadius.circular(999)),
      child: Text(
        label,
        style: AppTextStyles.tinyMedium.copyWith(color: AppColors.secondaryDeep, height: 1.2),
      ),
    );
  }
}
