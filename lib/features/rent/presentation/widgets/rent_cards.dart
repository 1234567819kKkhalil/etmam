import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/projects/presentation/widgets/details_card.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/presentation/widgets/rent_labels.dart';
import 'package:flutter/material.dart';

/// «مدة الإيجار»: المدد اللي حددها المعلن. اختيار مدة بيغيّر السعر بكرت العنوان.
class RentOptionsCard extends StatelessWidget {
  const RentOptionsCard({
    required this.options,
    required this.selected,
    required this.country,
    required this.onSelected,
    super.key,
  });

  final List<RentOption> options;
  final RentDuration? selected;
  final Country country;
  final ValueChanged<RentDuration> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DetailsCard(
      title: l10n.rentDurations,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(999)),
                child: Text(
                  l10n.rentOptionsCount(options.length),
                  style: AppTextStyles.tiny.copyWith(
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                    height: 1.2,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.rentOptionsHint,
                  style: AppTextStyles.caption.copyWith(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textMuted,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (index, option) in options.indexed) ...[
                if (index > 0) const SizedBox(width: 8),
                Expanded(
                  child: _OptionTile(
                    option: option,
                    selected: option.duration == selected,
                    country: country,
                    onTap: () => onSelected(option.duration),
                  ),
                ),
              ],
              // خيار واحد بياخد نص العرض مثل فيجما
              if (options.length == 1) ...[const SizedBox(width: 8), const Expanded(child: SizedBox())],
            ],
          ),
        ],
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({required this.option, required this.selected, required this.country, required this.onTap});

  final RentOption option;
  final bool selected;
  final Country country;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: selected ? AppColors.lavender : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.primary : AppColors.borderSubtle, width: selected ? 1.5 : 1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: selected ? AppColors.primary : AppColors.white,
                      shape: BoxShape.circle,
                      border: Border.all(color: selected ? AppColors.primary : AppColors.borderSubtle, width: 1.5),
                    ),
                    child: selected
                        ? const Center(child: AppIcon(AppIcons.check, size: 10, color: AppColors.white))
                        : null,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    option.duration.label(l10n),
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w700,
                      color: selected ? AppColors.primary : AppColors.ink,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                CurrencyFormatter.digits(option.amount, country),
                style: AppTextStyles.bodyLg.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(option.duration.per(l10n, country), style: DetailsText.tinyMuted),
            ],
          ),
        ),
      ),
    );
  }
}

/// «المرافق والمزايا»: شيبس بنفسجية فاتحة بعلامة صح.
class AmenitiesCard extends StatelessWidget {
  const AmenitiesCard({required this.items, super.key});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return DetailsCard(
      title: context.l10n.amenities,
      gap: 12,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final item in items)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const AppIcon(AppIcons.check, size: 14, color: AppColors.primaryVivid),
                  const SizedBox(width: 6),
                  Text(
                    item,
                    style: AppTextStyles.bodySm.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
