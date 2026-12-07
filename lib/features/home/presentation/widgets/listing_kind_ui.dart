import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:flutter/material.dart';

/// نصوص وألوان أنواع الإعلانات بالواجهة.
extension ListingKindUi on ListingKind {
  /// اسم الشيب بفلاتر «كل المشاريع».
  String filterLabel(AppLocalizations l10n) => switch (this) {
    ListingKind.sale => l10n.filterSale,
    ListingKind.private => l10n.filterPrivate,
    ListingKind.rent => l10n.filterRent,
    ListingKind.auction => l10n.filterAuction,
    ListingKind.financing => l10n.filterFinancing,
    ListingKind.sold => l10n.filterSold,
    ListingKind.agency => l10n.filterAgencies,
    ListingKind.distributor => l10n.filterDistributors,
    ListingKind.products => l10n.filterProducts,
    ListingKind.saudiFactory => l10n.filterSaudiFactories,
  };

  /// الشيب الصغير على صورة الكرت («للبيع»، «خاص»، «إيجار»، «سوم»).
  String badgeLabel(AppLocalizations l10n) => switch (this) {
    ListingKind.sale => l10n.badgeForSale,
    ListingKind.private => l10n.badgePrivate,
    ListingKind.rent => l10n.filterRent,
    ListingKind.auction => l10n.filterAuction,
    ListingKind.financing => l10n.badgeFinancing,
    ListingKind.sold => l10n.filterSold,
    ListingKind.agency => l10n.badgeAgency,
    ListingKind.distributor => l10n.badgeDistributor,
    ListingKind.products => l10n.badgeProduct,
    ListingKind.saudiFactory => l10n.badgeFactory,
  };

  Color get badgeColor => switch (this) {
    ListingKind.rent => AppColors.secondary,
    ListingKind.auction => AppColors.violet,
    ListingKind.sold => AppColors.primaryVivid,
    _ => AppColors.primaryDeep,
  };
}
