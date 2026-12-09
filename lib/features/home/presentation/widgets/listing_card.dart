import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/presentation/widgets/listing_kind_ui.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show NumberFormat;

/// شيب أسفل الصورة. الافتراضي نوع الإعلان، ومشاريع البيع بتعرض القسم («مطاعم»).
typedef ListingCardBadge = ({String label, Color color});

/// كرت «كل المشاريع» (167×250): صورة بظل، «جديد»، المشاهدات ورقم الإعلان، النوع، السعر والعلم.
class ListingCard extends StatelessWidget {
  const ListingCard({
    required this.listing,
    required this.onTap,
    super.key,
    this.badge,
    this.cornerBadge,
    this.priceCaption,
    this.photoOverlay,
    this.heroTag,
  });

  final Listing listing;
  final VoidCallback onTap;

  /// null = شيب نوع الإعلان («للبيع»، «سوم»...).
  final ListingCardBadge? badge;

  /// بدل «جديد» بالزاوية (مثلاً «ينتهي قريباً» بالسوم).
  final ListingCardBadge? cornerBadge;

  /// السطر تحت السعر بدل اسم العملة («أعلى سوم · ريال سعودي»).
  final String? priceCaption;

  /// فوق الصورة وتحت الشارات (قفل «مشروع خاص»، ختم «تم البيع»).
  final Widget? photoOverlay;

  /// إذا موجود الصورة بتطير لمعرض التفاصيل.
  final Object? heroTag;

  static const double height = 250;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, 6)),
        ],
      ),
      child: Material(
        color: AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: AppColors.borderCard),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 168,
                  child: heroTag == null
                      ? _Photo(listing: listing, badge: badge, cornerBadge: cornerBadge, overlay: photoOverlay)
                      : Hero(
                          tag: heroTag!,
                          child: _Photo(
                            listing: listing,
                            badge: badge,
                            cornerBadge: cornerBadge,
                            overlay: photoOverlay,
                          ),
                        ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(6, 10, 6, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listing.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _ink.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _priceLabel(context),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: _ink.copyWith(fontWeight: FontWeight.w700),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  priceCaption ?? _currencyLabel(context),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.tiny.copyWith(
                                    fontSize: 10,
                                    color: AppColors.textTertiary,
                                    height: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Semantics(
                            label: listing.country.nameAr,
                            child: CountryFlagBadge(country: listing.country),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static TextStyle get _ink => AppTextStyles.caption.copyWith(fontSize: 12.5, color: AppColors.primaryInk, height: 1.2);

  String _priceLabel(BuildContext context) {
    final l10n = context.l10n;
    final price = listing.price;
    if (price == null) return l10n.priceOnRequest;
    if (listing.priceTo != null) return CurrencyFormatter.compactRange(price, listing.priceTo!);
    final digits = CurrencyFormatter.digits(price, listing.country);
    return listing.kind == ListingKind.auction ? l10n.lastBid(digits) : digits;
  }

  String _currencyLabel(BuildContext context) {
    final l10n = context.l10n;
    final currency = listing.country.currencyNameAr;
    return switch (listing.rentPeriod) {
      RentPeriod.monthly => '$currency / ${l10n.perMonth}',
      RentPeriod.yearly => '$currency / ${l10n.perYear}',
      null => currency,
    };
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.listing, this.badge, this.cornerBadge, this.overlay});

  final Listing listing;
  final ListingCardBadge? badge;
  final ListingCardBadge? cornerBadge;
  final Widget? overlay;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          EtmamImage(listing.imageUrl),
          // ظل تحت عشان شيب النوع يبين على أي صورة
          const Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 60,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x000F0A1A), Color(0x8C0F0A1A)],
                ),
              ),
            ),
          ),
          ?overlay,
          if (cornerBadge != null || listing.isNew)
            PositionedDirectional(
              top: 0,
              start: 0,
              child: Container(
                constraints: const BoxConstraints(minWidth: 46),
                height: 24,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: cornerBadge?.color ?? AppColors.primaryVivid,
                  borderRadius: const BorderRadiusDirectional.only(
                    topStart: Radius.circular(14),
                    bottomEnd: Radius.circular(12),
                  ),
                ),
                child: Text(cornerBadge?.label ?? l10n.newTag, style: _badge.copyWith(fontSize: 10.5)),
              ),
            ),
          PositionedDirectional(
            end: 8,
            top: 8,
            child: _StatsPill(views: listing.views, number: listing.number),
          ),
          PositionedDirectional(
            start: 8,
            bottom: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
              decoration: BoxDecoration(
                color: badge?.color ?? listing.kind.badgeColor,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(badge?.label ?? listing.kind.badgeLabel(l10n), style: _badge),
            ),
          ),
        ],
      ),
    );
  }

  static TextStyle get _badge =>
      AppTextStyles.tiny.copyWith(fontSize: 10, fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2);
}

/// «👁 1,240   #5800» على الصورة.
class _StatsPill extends StatelessWidget {
  const _StatsPill({required this.views, required this.number});

  final int views;
  final int number;

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.tiny.copyWith(
      fontSize: 10,
      fontWeight: FontWeight.w700,
      color: AppColors.primaryInk,
      height: 1.2,
    );
    return Container(
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        textDirection: TextDirection.ltr,
        children: [
          const AppIcon(AppIcons.eye, size: 11, color: AppColors.primaryInk),
          const SizedBox(width: 3),
          Text(_compact(views), style: style),
          const SizedBox(width: 8),
          Text('#$number', style: style),
        ],
      ),
    );
  }

  static final NumberFormat _format = NumberFormat.decimalPattern('en');

  static String _compact(int value) => _format.format(value);
}
