import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/presentation/widgets/listing_card.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/seller_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:etmam/features/projects/presentation/widgets/market_overlays.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// شبكة إعلانات البائع (SP01 / SP02): عمودين بمسافة 12، والكرت نفس كرت الرئيسية
/// بس مكبّر لعرض 173 (فيجما 173×259) عشان يعبّي العمود بدون ما تتغيّر نسبه.
class SellerListingsGrid extends StatelessWidget {
  const SellerListingsGrid({required this.items, super.key, this.loading = false, this.skeletonCount = 4});

  final List<SellerListing> items;
  final bool loading;
  final int skeletonCount;

  static const double gap = 12;
  static const double _aspect = 167 / ListingCard.height;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.zero,
      itemCount: loading ? skeletonCount : items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: gap,
        mainAxisSpacing: gap,
        childAspectRatio: _aspect,
      ),
      itemBuilder: (context, index) => loading
          ? const EtmamSkeleton(radius: 18)
          : SellerListingTile(listing: items[index], index: index),
    );
  }
}

/// كرت إعلان البائع: شارة النوع بالزاوية، القسم تحت الصورة، وبيفتح تفاصيل نوعه.
class SellerListingTile extends StatelessWidget {
  const SellerListingTile({required this.listing, required this.index, super.key});

  final SellerListing listing;
  final int index;

  String get _route => switch (listing.kind) {
    ListingKind.auction => AppRoutes.auctionDetails(listing.id),
    ListingKind.rent => AppRoutes.rentalDetails(listing.id),
    ListingKind.private => AppRoutes.privateProjectDetails(listing.id),
    ListingKind.sold => AppRoutes.soldProjectDetails(listing.id),
    _ => AppRoutes.projectDetails(listing.id),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final currency = listing.country.currencyNameAr;
    final card = ListingCard(
      listing: listing,
      // القسم تحت الصورة بشيب شفاف غامق («مطاعم»، «شقق»)
      badge: (label: listing.categoryLabel, color: AppColors.shade.withValues(alpha: 0.55)),
      cornerBadge: listing.kind == ListingKind.private
          ? null
          : (label: listing.kind.sellerLabel(l10n), color: listing.kind.sellerBadgeColor),
      priceCaption: switch (listing.kind) {
        ListingKind.auction => l10n.highestBidCaption(currency),
        ListingKind.sold => l10n.soldPriceCaption(currency),
        _ => null,
      },
      photoOverlay: switch (listing.kind) {
        ListingKind.private => const PrivateCardOverlay(),
        ListingKind.sold => const SoldCardOverlay(),
        _ => null,
      },
      onTap: () => context.push(_route),
    );

    return EtmamFadeUpIn(
      key: ValueKey('${listing.kind.apiValue}-${listing.id}'),
      delay: Duration(milliseconds: 45 * (index % 10)),
      child: FittedBox(
        child: SizedBox(width: 167, height: ListingCard.height, child: card),
      ),
    );
  }
}

/// «الكل (14) · بيع وتقبيل (9) · سوم (2) · خاص (1) · إيجار (2)» (الأنواع الفاضية ما بتطلع).
class SellerKindChips extends StatelessWidget {
  const SellerKindChips({required this.counts, required this.selected, required this.onSelect, super.key});

  final SellerListingCounts counts;
  final ListingKind? selected;
  final ValueChanged<ListingKind?> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final chips = [
      SellerKindChip(
        label: l10n.kindCount(l10n.sellerKindAll, counts.all),
        selected: selected == null,
        onTap: () => onSelect(null),
      ),
      for (final kind in sellerListingKinds)
        if (counts.of(kind) > 0)
          SellerKindChip(
            label: l10n.kindCount(kind.sellerLabel(l10n), counts.of(kind)),
            selected: selected == kind,
            onTap: () => onSelect(kind),
          ),
    ];
    // فيجما: الشيبس بتتوزع على العرض كله، وإذا قلّت بتصف من اليمين بمسافة 8
    return chips.length >= 5
        ? Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: chips)
        : Wrap(spacing: 8, runSpacing: 8, children: chips);
  }
}
