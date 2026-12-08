import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:flutter/painting.dart';

/// شيب حالة الإعلان (DL03).
typedef MyAdChip = ({String label, Color background, Color ink});

extension MyAdUi on MyAd {
  String typeLabel(AppLocalizations l10n) => isRent ? l10n.adTypeRent : l10n.adTypeSale;

  MyAdChip chip(AppLocalizations l10n) => switch (status) {
    MyAdStatus.active => (label: l10n.adStatusActive, background: AppColors.lilac, ink: AppColors.verifiedBadge),
    MyAdStatus.paused => (
      label: l10n.adStatusPaused,
      background: AppColors.paused.withValues(alpha: 0.1),
      ink: AppColors.paused,
    ),
    MyAdStatus.review => (label: l10n.adStatusReview, background: AppColors.secondarySoft, ink: AppColors.secondary),
    MyAdStatus.closed => (
      label: isRent ? l10n.adStatusRented : l10n.adStatusSold,
      background: AppColors.primary,
      ink: AppColors.white,
    ),
  };
}

extension MyAdsFilterUi on MyAdsFilter {
  String label(AppLocalizations l10n, int count) => switch (this) {
    MyAdsFilter.all => l10n.adsFilterAll(count),
    MyAdsFilter.active => l10n.adsFilterActive(count),
    MyAdsFilter.paused => l10n.adsFilterPaused(count),
    MyAdsFilter.review => l10n.adsFilterReview(count),
    MyAdsFilter.closed => l10n.adsFilterClosed(count),
  };
}
