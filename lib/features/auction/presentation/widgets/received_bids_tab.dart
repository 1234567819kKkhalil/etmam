import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/etmam_countdown.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/deals_actions.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/my_bids_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL02 / DL02B · طلبات المساومة: السومات اللي وصلت على إعلاناتي بالسوم.
class ReceivedBidsTab extends StatelessWidget {
  const ReceivedBidsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MyAuctionsCubit, PhasedState<MyAuction>>(
      builder: (context, state) {
        final cubit = context.read<MyAuctionsCubit>();
        return RefreshIndicator(
          onRefresh: () => cubit.load(silent: true),
          child: ListView(
            padding: dealsListPadding(context),
            children: [
              DealsPhaseChips(
                phase: state.phase,
                liveCount: state.live.length,
                endedCount: state.ended.length,
                onSelect: cubit.selectPhase,
              ),
              const SizedBox(height: 12),
              ...switch (state.status) {
                LoadStatus.loading => [
                  for (var index = 0; index < 3; index++) ...[
                    if (index > 0) const SizedBox(height: 12),
                    const DealCardSkeleton(),
                  ],
                ],
                LoadStatus.failure => [
                  DealsMessage(
                    icon: AppIcons.handshake,
                    title: state.errorMessage ?? l10n.genericError,
                    action: l10n.retry,
                    onAction: cubit.load,
                  ),
                ],
                LoadStatus.ready when state.items.isEmpty => [
                  DealsMessage(
                    icon: AppIcons.handshake,
                    title: state.phase == DealsPhase.live ? l10n.noLiveAuctions : l10n.noEndedAuctions,
                    body: l10n.noAuctionsBody,
                  ),
                ],
                LoadStatus.ready => [
                  for (final (index, auction) in state.items.indexed) ...[
                    if (index > 0) const SizedBox(height: 12),
                    EtmamFadeUpIn(
                      key: ValueKey('${state.phase.name}-${auction.id}'),
                      delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
                      child: MyAuctionCard(auction: auction),
                    ),
                  ],
                ],
              },
            ],
          ),
        );
      },
    );
  }
}

class MyAuctionCard extends StatelessWidget {
  const MyAuctionCard({required this.auction, super.key});

  final MyAuction auction;

  /// «شوف السومات»: لما يرجع (قبل، مدّد، أو أنهى) بنحدّث القائمة والأرقام.
  Future<void> _openBids(BuildContext context) async {
    final cubit = context.read<MyAuctionsCubit>();
    await context.push<void>(AppRoutes.auctionBids(auction.id));
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String money(num amount) => CurrencyFormatter.format(amount, auction.country);
    final noBids = auction.bidsCount == 0;

    final DealChip? chip;
    if (!auction.ended) {
      chip = auction.hasNewBid
          ? (label: l10n.newBidChip, background: AppColors.secondarySoft, ink: AppColors.secondary)
          : null;
    } else {
      chip = auction.sold
          ? (label: l10n.adStatusSold, background: AppColors.lilac, ink: AppColors.verifiedBadge)
          : (label: l10n.endedNoSale, background: AppColors.divider, ink: AppColors.textMuted);
    }

    return DealCard(
      onTap: () => _openBids(context),
      children: [
        if (auction.ended)
          DealCardTop(
            title: auction.title,
            imageUrl: auction.imageUrl,
            time: l10n.endedOn(ArabicDate.dayMonth(auction.endsAt)),
            chip: chip,
          )
        else
          EtmamCountdown(
            endsAt: auction.endsAt,
            builder: (context, _) => DealCardTop(
              title: auction.title,
              imageUrl: auction.imageUrl,
              time: DealsLabels.timeLeft(l10n, auction.endsAt),
              urgent: DealsLabels.isUrgent(auction.endsAt),
              chip: chip,
            ),
          ),
        DealNums(
          tiles: auction.sold
              ? [
                  DealNumTile(label: l10n.acceptedBidLabel, value: money(auction.highestBid), highlight: true),
                  DealNumTile(label: l10n.buyerLabel, value: auction.buyerName ?? '–'),
                  DealNumTile(label: l10n.bidsLabel, value: '${auction.bidsCount}'),
                ]
              : [
                  if (noBids)
                    DealNumTile(label: l10n.openingPriceLabel, value: money(auction.openingPrice))
                  else
                    DealNumTile(label: l10n.highestBid, value: money(auction.highestBid), highlight: true),
                  DealNumTile(label: l10n.bidsLabel, value: '${auction.bidsCount}'),
                  DealNumTile(label: l10n.biddersLabel, value: '${auction.biddersCount}'),
                ],
        ),
        if (auction.sold)
          DealButton(
            label: l10n.contactTopBidder,
            icon: AppIcons.chat,
            style: DealButtonStyle.gradient,
            onTap: () => DealsActions.chat(context, auction.buyerId),
          )
        else
          DealButton(
            label: l10n.viewBids(auction.bidsCount),
            style: auction.ended ? DealButtonStyle.outline : DealButtonStyle.gradient,
            pill: !auction.ended,
            onTap: () => _openBids(context),
          ),
      ],
    );
  }
}
