import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/etmam_countdown.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/deals_actions.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL01 / DL01B · مساوماتي: «شغّالة / منتهية» وكروت السوم.
class MyBidsTab extends StatelessWidget {
  const MyBidsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MyBidsCubit, PhasedState<MyBid>>(
      builder: (context, state) {
        final cubit = context.read<MyBidsCubit>();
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
                    icon: AppIcons.gavel,
                    title: state.errorMessage ?? l10n.genericError,
                    action: l10n.retry,
                    onAction: cubit.load,
                  ),
                ],
                LoadStatus.ready when state.items.isEmpty => [
                  DealsMessage(
                    icon: AppIcons.gavel,
                    title: state.phase == DealsPhase.live ? l10n.noLiveBids : l10n.noEndedBids,
                    body: l10n.noBidsBody,
                  ),
                ],
                LoadStatus.ready => [
                  for (final (index, bid) in state.items.indexed) ...[
                    if (index > 0) const SizedBox(height: 12),
                    EtmamFadeUpIn(
                      key: ValueKey('${state.phase.name}-${bid.auctionId}'),
                      delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
                      child: MyBidCard(bid: bid),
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

/// حشوة قوائم «صفقاتي»: 16 من الجوانب، وتحت مسافة البوتم نفيجيشن.
EdgeInsets dealsListPadding(BuildContext context) =>
    EdgeInsets.fromLTRB(16, 14, 16, 24 + MediaQuery.paddingOf(context).bottom);

class MyBidCard extends StatelessWidget {
  const MyBidCard({required this.bid, super.key});

  final MyBid bid;

  Future<void> _openDetails(BuildContext context) async {
    final cubit = context.read<MyBidsCubit>();
    await context.push<void>(AppRoutes.myBidDetails(bid.auctionId));
    // ممكن زاد سومه من التفاصيل
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  Future<void> _raise(BuildContext context) async {
    final cubit = context.read<MyBidsCubit>();
    final placed = await DealsActions.raiseBid(context, bid.auctionId);
    if (placed && !cubit.isClosed) await cubit.load(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = bid.status;
    String money(num amount) => CurrencyFormatter.format(amount, bid.country);

    return DealCard(
      onTap: () => _openDetails(context),
      children: [
        if (status.isLive)
          // العدّاد بيمشي بالثواني تحت 6 ساعات
          EtmamCountdown(
            endsAt: bid.endsAt,
            builder: (context, _) => DealCardTop(
              title: bid.title,
              imageUrl: bid.imageUrl,
              time: DealsLabels.timeLeft(l10n, bid.endsAt),
              urgent: DealsLabels.isUrgent(bid.endsAt),
              chip: status.chip(l10n),
            ),
          )
        else
          DealCardTop(
            title: bid.title,
            imageUrl: bid.imageUrl,
            time: l10n.endedOn(ArabicDate.dayMonth(bid.endsAt)),
            chip: status.chip(l10n),
          ),
        DealNums(
          tiles: switch (status) {
            MyBidStatus.won => [DealNumTile(label: l10n.finalPrice, value: money(bid.myAmount), highlight: true)],
            MyBidStatus.lost => [
              DealNumTile(label: l10n.yourBid, value: money(bid.myAmount)),
              DealNumTile(label: l10n.finalPrice, value: money(bid.highestAmount)),
            ],
            MyBidStatus.outbid || MyBidStatus.leading => [
              DealNumTile(label: l10n.yourBid, value: money(bid.myAmount), highlight: status == MyBidStatus.leading),
              DealNumTile(
                label: l10n.highestBid,
                value: money(bid.highestAmount),
                highlight: status == MyBidStatus.outbid,
              ),
            ],
          },
        ),
        switch (status) {
          MyBidStatus.outbid => Row(
            children: [
              Expanded(
                child: DealButton(
                  label: l10n.notifRaiseBid,
                  icon: AppIcons.arrowUp,
                  style: DealButtonStyle.orange,
                  onTap: () => _raise(context),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DealButton(
                  label: l10n.auctionDetails,
                  style: DealButtonStyle.outline,
                  pill: false,
                  onTap: () => _openDetails(context),
                ),
              ),
            ],
          ),
          MyBidStatus.won => DealButton(
            label: l10n.contactSellerToComplete,
            icon: AppIcons.chat,
            style: DealButtonStyle.gradient,
            onTap: () => DealsActions.chat(context, bid.sellerId),
          ),
          MyBidStatus.leading || MyBidStatus.lost => DealButton(
            label: l10n.auctionDetails,
            style: DealButtonStyle.outline,
            pill: false,
            onTap: () => _openDetails(context),
          ),
        },
      ],
    );
  }
}
