import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/deals_actions.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:etmam/features/auction/presentation/widgets/auction_info_card.dart';
import 'package:etmam/features/auction/presentation/widgets/deal_details_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL01-5 · «تفاصيل السوم» من مساوماتي: الحالة والعدّاد، سجل سوماتي، و«زد سومك · أقل مبلغ».
class MyBidDetailsPage extends StatelessWidget {
  const MyBidDetailsPage({super.key});

  Future<void> _raise(BuildContext context) async {
    final cubit = context.read<MyBidDetailsCubit>();
    final placed = await DealsActions.raiseBid(context, cubit.auctionId);
    if (placed && !cubit.isClosed) await cubit.load(silent: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MyBidDetailsCubit, DealDetailsState<MyBidDetails>>(
      builder: (context, state) {
        final details = state.data;
        final cubit = context.read<MyBidDetailsCubit>();
        return Scaffold(
          backgroundColor: AppColors.scaffold,
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: DealHero(listing: details?.listing)),
              if (details == null)
                SliverToBoxAdapter(
                  child: state.status == LoadStatus.failure
                      ? DealsMessage(
                          icon: AppIcons.gavel,
                          title: state.errorMessage ?? l10n.genericError,
                          action: l10n.retry,
                          onAction: cubit.load,
                        )
                      : const DealDetailsSkeleton(),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  sliver: SliverList.list(
                    children: [
                      EtmamFadeUpIn(child: _StatusCard(details: details)),
                      const SizedBox(height: 14),
                      EtmamFadeUpIn(
                        delay: const Duration(milliseconds: 60),
                        child: _HistoryCard(details: details),
                      ),
                      const SizedBox(height: 14),
                      DealButton(
                        label: l10n.viewFullProject,
                        icon: AppIcons.file,
                        style: DealButtonStyle.outline,
                        pill: false,
                        onTap: () => unawaited(context.push(AppRoutes.auctionDetails(details.listing.id))),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          bottomNavigationBar: details == null ? null : _bottomBar(context, details),
        );
      },
    );
  }

  Widget? _bottomBar(BuildContext context, MyBidDetails details) {
    final l10n = context.l10n;
    final Widget pill;
    switch (details.status) {
      case MyBidStatus.outbid:
        pill = EtmamArrowPill(
          label: l10n.raiseBidMin(CurrencyFormatter.format(details.minNextBid, details.listing.country)),
          color: AppColors.secondary,
          onTap: () => _raise(context),
        );
      case MyBidStatus.won:
        pill = EtmamArrowPill(
          label: l10n.contactSellerToComplete,
          onTap: () => DealsActions.chat(context, details.sellerId),
        );
      case MyBidStatus.leading || MyBidStatus.lost:
        return null;
    }
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: AppColors.softShadow, blurRadius: 20, offset: Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 12), child: pill),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.details});

  final MyBidDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = details.status;
    String money(num amount) => CurrencyFormatter.format(amount, details.listing.country);
    return DealSectionCard(
      children: [
        Row(
          children: [
            DealStatusChip(chip: status.chip(l10n), fontSize: 12),
            const Spacer(),
            if (!status.isLive)
              DealStatusChip(
                chip: (
                  label: l10n.auctionEndedAt(ArabicDate.dayMonth(details.endsAt)),
                  background: AppColors.surfaceSoft,
                  ink: AppColors.textMuted,
                ),
              ),
          ],
        ),
        if (status.isLive) AuctionCountdown(endsAt: details.endsAt),
        DealBigNums(
          items: [
            (l10n.yourBid, money(details.myAmount), status == MyBidStatus.leading || status == MyBidStatus.won),
            (
              status.isLive ? l10n.highestBid : l10n.finalPrice,
              money(details.highestAmount),
              status == MyBidStatus.outbid,
            ),
            (l10n.openingPriceLabel, money(details.openingPrice), false),
          ],
        ),
      ],
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.details});

  final MyBidDetails details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final history = details.history;
    return DealSectionCard(
      title: l10n.myBidHistory,
      children: [
        for (final (index, bid) in history.indexed)
          BidRow(bid: bid, country: details.listing.country, top: index == 0),
      ],
    );
  }
}
