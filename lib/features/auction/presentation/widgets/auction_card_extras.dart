import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/projects/presentation/pages/projects_page.dart';
import 'package:flutter/material.dart';

/// كرت السوم بـ SM01: «ينتهي قريباً» بالزاوية، و«أعلى سوم · ريال سعودي» تحت السعر.
ProjectCardExtras auctionCardExtras(BuildContext context, AuctionListing auction) {
  final l10n = context.l10n;
  return (
    corner: auction.isEndingSoon(DateTime.now()) ? (label: l10n.endingSoonBadge, color: AppColors.violet) : null,
    priceCaption: l10n.highestBidCaption(auction.country.currencyNameAr),
    overlay: null,
  );
}
