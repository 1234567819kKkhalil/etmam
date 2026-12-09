import 'dart:async';

import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/core/widgets/etmam_countdown.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/projects/presentation/widgets/details_card.dart';
import 'package:flutter/material.dart';

/// «● سوم مباشر» (خلفية #FDF1EC ونقطة بتنبض).
class LiveAuctionPill extends StatefulWidget {
  const LiveAuctionPill({super.key});

  @override
  State<LiveAuctionPill> createState() => _LiveAuctionPillState();
}

class _LiveAuctionPillState extends State<LiveAuctionPill> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: AppColors.expiredSoft, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          FadeTransition(
            opacity: Tween<double>(begin: 0.35, end: 1).animate(_pulse),
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(color: AppColors.expired, shape: BoxShape.circle),
            ),
          ),
          const SizedBox(width: 6),
          Text(
            context.l10n.liveAuction,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.expired, height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// «تفاصيل السوم» (SD01): العدّاد، السوم الحالي، الأرقام، وسجل السوم.
class AuctionInfoCard extends StatelessWidget {
  const AuctionInfoCard({required this.auction, required this.country, super.key});

  final AuctionInfo auction;
  final Country country;

  static const int _visibleBids = 3;

  void _showAllBids(BuildContext context) {
    final l10n = context.l10n;
    unawaited(
      showEtmamBottomSheet<void>(
        context,
        title: l10n.bidHistory,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (index, bid) in auction.bids.indexed) ...[
              if (index > 0) const SizedBox(height: 8),
              _BidRow(bid: bid, top: index == 0, country: country),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String money(num value) => CurrencyFormatter.format(value, country);

    return DetailsCard(
      title: l10n.auctionDetailsTitle,
      trailing: const LiveAuctionPill(),
      gap: 14,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.auctionEndsIn, style: DetailsText.muted),
          const SizedBox(height: 14),
          AuctionCountdown(endsAt: auction.endsAt),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(l10n.currentBid, style: DetailsText.muted)),
                    if (auction.increase > 0)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: AppColors.lilac, borderRadius: BorderRadius.circular(999)),
                        child: Text(
                          '+${money(auction.increase)}',
                          style: AppTextStyles.tiny.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primaryVivid,
                            height: 1.2,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                // الرقم بيتبدّل بحركة لما حدا يسوم
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween(begin: const Offset(0, 0.3), end: Offset.zero).animate(animation),
                      child: child,
                    ),
                  ),
                  child: Text(
                    money(auction.currentBid),
                    key: ValueKey(auction.currentBid),
                    style: AppTextStyles.h2.copyWith(fontSize: 24, color: AppColors.primary, height: 1.2),
                  ),
                ),
                const SizedBox(height: 4),
                Text(l10n.openingPrice(money(auction.openingPrice)), style: DetailsText.muted),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _SmallStat(label: l10n.biddersLabel, value: l10n.biddersCount(auction.biddersCount)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SmallStat(label: l10n.bidsCountLabel, value: l10n.bidsCount(auction.bidsCount)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SmallStat(label: l10n.minIncrement, value: money(auction.minIncrement)),
              ),
            ],
          ),
          if (auction.bids.isNotEmpty) ...[
            const SizedBox(height: 14),
            const Divider(height: 1, thickness: 1, color: AppColors.borderCard),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.bidHistory,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                      height: 1.2,
                    ),
                  ),
                ),
                if (auction.bids.length > _visibleBids)
                  InkWell(
                    onTap: () => _showAllBids(context),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      child: Text(
                        l10n.seeAll,
                        style: AppTextStyles.caption.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.primary,
                          height: 1.2,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            for (final (index, bid) in auction.bids.take(_visibleBids).indexed) ...[
              if (index > 0) const SizedBox(height: 8),
              _BidRow(bid: bid, top: index == 0, country: country),
            ],
          ],
        ],
      ),
    );
  }
}

/// أربع مربعات (يوم، ساعة، دقيقة، ثانية) بتعدّ كل ثانية، والثواني برتقالية.
/// العدّاد بأربع مربعات (يوم · ساعة · دقيقة · ثانية) — بيستخدمه كمان «صفقاتي».
class AuctionCountdown extends StatelessWidget {
  const AuctionCountdown({required this.endsAt, super.key});

  final DateTime endsAt;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return EtmamCountdown(
      endsAt: endsAt,
      builder: (context, left) {
        String two(int value) => value.toString().padLeft(2, '0');
        final parts = [
          (two(left.inDays), l10n.unitDay, false),
          (two(left.inHours % 24), l10n.unitHourFull, false),
          (two(left.inMinutes % 60), l10n.unitMinuteFull, false),
          (two(left.inSeconds % 60), l10n.unitSecondFull, true),
        ];
        return Row(
          children: [
            for (final (index, (value, unit, accent)) in parts.indexed) ...[
              if (index > 0) const SizedBox(width: 8),
              Expanded(
                child: AuctionCountdownBox(value: value, unit: unit, accent: accent),
              ),
            ],
          ],
        );
      },
    );
  }
}

class AuctionCountdownBox extends StatelessWidget {
  const AuctionCountdownBox({required this.value, required this.unit, required this.accent, super.key});

  final String value;
  final String unit;

  /// الثواني (برتقالي).
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(
        color: accent ? AppColors.expiredSoft : AppColors.lavender,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween(begin: const Offset(0, -0.35), end: Offset.zero).animate(animation),
                child: child,
              ),
            ),
            child: Text(
              value,
              key: ValueKey(value),
              textDirection: TextDirection.ltr,
              style: AppTextStyles.h2.copyWith(color: accent ? AppColors.expired : AppColors.primary, height: 1.2),
            ),
          ),
          const SizedBox(height: 2),
          Text(unit, style: DetailsText.tinyMuted),
        ],
      ),
    );
  }
}

class _SmallStat extends StatelessWidget {
  const _SmallStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: DetailsText.tinyMuted),
          const SizedBox(height: 3),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// سطر بسجل السوم: الصورة، الاسم («الأعلى» للأول)، قديش صار، والمبلغ.
class _BidRow extends StatelessWidget {
  const _BidRow({required this.bid, required this.top, required this.country});

  final AuctionBid bid;
  final bool top;
  final Country country;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final avatar = bid.avatarUrl;
    final name = bid.bidderName.trim();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: top ? AppColors.lilac : AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          ClipOval(
            child: SizedBox.square(
              dimension: 34,
              child: avatar == null
                  ? ColoredBox(
                      color: AppColors.lavender,
                      child: Center(
                        child: Text(
                          name.isEmpty ? '؟' : name.characters.first,
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                            height: 1.2,
                          ),
                        ),
                      ),
                    )
                  : EtmamImage(avatar),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySm.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                          height: 1.2,
                        ),
                      ),
                    ),
                    if (top) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryVivid,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          l10n.topBid,
                          style: AppTextStyles.tiny.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(TimeAgo.format(bid.placedAt), style: DetailsText.tinyMuted),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            CurrencyFormatter.format(bid.amount, country),
            style: AppTextStyles.bodyMd.copyWith(
              fontWeight: FontWeight.w700,
              color: top ? AppColors.primaryVivid : AppColors.ink,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
