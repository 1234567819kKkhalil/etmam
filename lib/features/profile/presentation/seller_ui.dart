import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:flutter/material.dart';

/// أنواع الإعلانات اللي بتطلع كشيبس ببروفايل البائع (بنفس ترتيب فيجما من اليمين).
const List<ListingKind> sellerListingKinds = [
  ListingKind.sale,
  ListingKind.auction,
  ListingKind.private,
  ListingKind.rent,
];

extension SellerListingKindUi on ListingKind {
  /// اسم الشيب («بيع وتقبيل»، «سوم»، «خاص»، «إيجار»).
  String sellerLabel(AppLocalizations l10n) => switch (this) {
    ListingKind.auction => l10n.sellerKindAuction,
    ListingKind.private => l10n.sellerKindPrivate,
    ListingKind.rent => l10n.sellerKindRent,
    ListingKind.sold => l10n.filterSold,
    _ => l10n.sellerKindSale,
  };

  /// لون شارة الزاوية على كرت البروفايل.
  Color get sellerBadgeColor => switch (this) {
    ListingKind.auction => AppColors.secondary,
    ListingKind.rent => AppColors.rentBadge,
    ListingKind.sold => AppColors.seal,
    _ => AppColors.primary,
  };
}

extension SellerTrustUi on SellerTrust {
  /// «خلال ساعة» / «خلال 3 ساعات» / «خلال يوم».
  String responseLabel(AppLocalizations l10n) => switch (responseMinutes) {
    <= 60 => l10n.responseWithinHour,
    < 1440 => l10n.responseWithinHours((responseMinutes / 60).ceil()),
    <= 1440 => l10n.responseWithinDay,
    _ => l10n.responseWithinDays,
  };
}

extension RatingTagUi on RatingTag {
  String label(AppLocalizations l10n) => switch (this) {
    RatingTag.politeDealing => l10n.tagPoliteDealing,
    RatingTag.fastReply => l10n.tagFastReply,
    RatingTag.accurateInfo => l10n.tagAccurateInfo,
    RatingTag.punctual => l10n.tagPunctual,
    RatingTag.completePapers => l10n.tagCompletePapers,
    RatingTag.other => l10n.tagOther,
  };
}

extension ReportReasonUi on ReportReason {
  String label(AppLocalizations l10n) => switch (this) {
    ReportReason.wrongInfo => l10n.reasonWrongInfo,
    ReportReason.prepayment => l10n.reasonPrepayment,
    ReportReason.fraud => l10n.reasonFraud,
    ReportReason.rudeBehavior => l10n.reasonRude,
    ReportReason.spam => l10n.reasonSpam,
    ReportReason.other => l10n.reasonOther,
  };
}

extension SellerListingsSortUi on SellerListingsSort {
  String label(AppLocalizations l10n) => switch (this) {
    SellerListingsSort.newest => l10n.sortNewest,
    SellerListingsSort.priceLow => l10n.sortPriceLow,
    SellerListingsSort.priceHigh => l10n.sortPriceHigh,
    SellerListingsSort.mostViewed => l10n.sortMostViewed,
  };
}
