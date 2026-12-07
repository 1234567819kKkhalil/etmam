import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:flutter/material.dart';

/// شيبس «كل المشاريع» بترتيب فيجما + شيب سقف السعر البرتقالي (✎ بيفتح النافذة).
class ListingFilters extends StatelessWidget {
  const ListingFilters({
    required this.selected,
    required this.priceCap,
    required this.onKindSelected,
    required this.onPriceTap,
    super.key,
  });

  final ListingKind? selected;
  final PriceCap? priceCap;
  final ValueChanged<ListingKind?> onKindSelected;
  final VoidCallback onPriceTap;

  static const List<ListingKind> _firstRow = [
    ListingKind.sale,
    ListingKind.private,
    ListingKind.rent,
    ListingKind.auction,
    ListingKind.financing,
    ListingKind.sold,
  ];

  static const List<ListingKind> _business = [
    ListingKind.agency,
    ListingKind.distributor,
    ListingKind.products,
    ListingKind.saudiFactory,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    Widget kindChip(ListingKind kind) => _FilterChip(
      label: kind.filterLabel(l10n),
      selected: selected == kind,
      // «تم البيع» إطاره بنفسجي حتى وهو مش مختار (مثل فيجما)
      accent: kind == ListingKind.sold ? AppColors.primaryVivid : null,
      onTap: () => onKindSelected(kind),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Wrap(
        spacing: 6,
        runSpacing: 8,
        children: [
          _FilterChip(label: l10n.filterAll, selected: selected == null, onTap: () => onKindSelected(null)),
          for (final kind in _firstRow) kindChip(kind),
          _PriceChip(cap: priceCap, onTap: onPriceTap),
          for (final kind in _business) kindChip(kind),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({required this.label, required this.selected, required this.onTap, this.accent});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.primaryDeep : AppColors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? AppColors.primaryDeep : (accent ?? AppColors.borderCard)),
          ),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: AppTextStyles.tinyMedium.copyWith(
              color: selected ? AppColors.white : (accent ?? AppColors.textPrimary),
              height: 1.2,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}

/// «أقل من 10 آلاف ر.س ✎» لما الفلتر شغّال، و«السعر ✎» لما مش شغّال.
class _PriceChip extends StatelessWidget {
  const _PriceChip({required this.cap, required this.onTap});

  final PriceCap? cap;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final active = cap != null;
    final label = active
        ? l10n.priceUnder('${CurrencyFormatter.compact(cap!.amount)} ${cap!.country.currencySymbol}')
        : l10n.filterPrice;

    return Semantics(
      button: true,
      selected: active,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? AppColors.secondarySoft : AppColors.white,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: active ? AppColors.secondary : AppColors.borderCard, width: active ? 1.5 : 1),
          ),
          child: Text(
            '$label  ✎',
            style: AppTextStyles.tiny.copyWith(
              fontSize: 11.5,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? AppColors.secondaryDeep : AppColors.textPrimary,
              height: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
