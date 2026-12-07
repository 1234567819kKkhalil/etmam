import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_countdown.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/home/domain/entities/auction_preview.dart';
import 'package:flutter/material.dart';

/// «سوم ينتهي قريباً»: كروت أفقية 250×227 بإطار متدرّج وعدّاد على الصورة.
class EndingSoonList extends StatelessWidget {
  const EndingSoonList({required this.auctions, required this.onOpen, required this.onBid, super.key});

  final List<AuctionPreview> auctions;
  final ValueChanged<AuctionPreview> onOpen;
  final ValueChanged<AuctionPreview> onBid;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // 227 الكرت + مساحة للظل
      height: 245,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(24, 2, 24, 16),
        itemCount: auctions.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) => AuctionCard(
          auction: auctions[index],
          onTap: () => onOpen(auctions[index]),
          onBid: () => onBid(auctions[index]),
        ),
      ),
    );
  }
}

class AuctionCard extends StatelessWidget {
  const AuctionCard({required this.auction, required this.onTap, required this.onBid, super.key});

  final AuctionPreview auction;
  final VoidCallback onTap;
  final VoidCallback onBid;

  static const LinearGradient _border = LinearGradient(
    colors: [AppColors.primary, Color(0xFF9E5CD9), AppColors.secondary],
    begin: AlignmentDirectional.topStart,
    end: AlignmentDirectional.bottomEnd,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    // الإطار المتدرّج 1.6: كونتينر بتدرّج وجواه الكرت الأبيض
    return Container(
      width: 250,
      padding: const EdgeInsets.all(1.6),
      decoration: BoxDecoration(
        gradient: _border,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.12), blurRadius: 22, offset: const Offset(0, 8)),
        ],
      ),
      child: Material(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.4),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(
                  height: 132,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        EtmamImage(auction.imageUrl),
                        PositionedDirectional(end: 10, top: 10, child: _TimerPill(endsAt: auction.endsAt)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  auction.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, height: 1.2),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const AppIcon(AppIcons.gavel, size: 12, color: Color(0xFF8C859E)),
                              const SizedBox(width: 4),
                              Text(
                                l10n.highestBid,
                                style: AppTextStyles.tinyMedium.copyWith(color: const Color(0xFF8C859E), height: 1.2),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            CurrencyFormatter.format(auction.highestBid, auction.country),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.price.copyWith(height: 1.2),
                          ),
                        ],
                      ),
                    ),
                    Material(
                      color: AppColors.primary,
                      shape: const StadiumBorder(),
                      child: InkWell(
                        onTap: onBid,
                        customBorder: const StadiumBorder(),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          child: Text(
                            l10n.bidNow,
                            style: AppTextStyles.caption.copyWith(
                              color: AppColors.white,
                              fontWeight: FontWeight.w700,
                              height: 1.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// العدّاد البرتقالي على الصورة («02:14:36 ⏱»).
class _TimerPill extends StatelessWidget {
  const _TimerPill({required this.endsAt});

  final DateTime endsAt;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(AppIcons.clock, size: 12, color: AppColors.white),
          const SizedBox(width: 6),
          EtmamCountdown(
            endsAt: endsAt,
            builder: (context, left) => Text(
              left.clock,
              textDirection: TextDirection.ltr,
              style: AppTextStyles.tinyMedium.copyWith(
                color: AppColors.white,
                height: 1.2,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
