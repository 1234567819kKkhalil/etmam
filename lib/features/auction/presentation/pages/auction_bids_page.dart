import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/arabic_date.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/deals_actions.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:etmam/features/auction/presentation/widgets/auction_info_card.dart';
import 'package:etmam/features/auction/presentation/widgets/deal_details_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/extend_auction_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL02C · «شوف السومات» على إعلاني بالسوم: العدّاد، السومات اللي وصلت،
/// وقبول أعلى سوم (DL02C-1/2)، التمديد (DL02C-3)، والإنهاء (DL02C-5).
class AuctionBidsPage extends StatefulWidget {
  const AuctionBidsPage({super.key});

  @override
  State<AuctionBidsPage> createState() => _AuctionBidsPageState();
}

class _AuctionBidsPageState extends State<AuctionBidsPage> {
  /// أول 4 سومات، و«عرض الكل» بيفتح الباقي.
  static const int _collapsed = 4;

  bool _expanded = false;
  bool _busy = false;

  Future<void> _accept(AuctionBids data) async {
    final top = data.top;
    if (top == null || _busy) return;
    final l10n = context.l10n;
    final cubit = context.read<AuctionBidsCubit>();
    final confirmed = await showEtmamConfirmSheet(
      context,
      icon: AppIcons.handshake,
      title: l10n.acceptBidTitle(top.bidderName),
      body: l10n.acceptBidBody(top.bidderName),
      confirmLabel: l10n.confirmAccept,
      cancelLabel: l10n.cancel,
      tone: EtmamConfirmTone.primary,
      extra: _AmountBox(
        amount: CurrencyFormatter.format(top.amount, data.listing.country),
        caption: l10n.acceptBidCaption(data.auction.bidsCount),
      ),
    );
    if (!confirmed || !mounted) return;
    setState(() => _busy = true);
    final accepted = await cubit.accept(top);
    if (!mounted) return;
    setState(() => _busy = false);
    if (accepted == null) return _failed(cubit.state.errorMessage);
    unawaited(HapticFeedback.mediumImpact());
    unawaited(context.pushReplacement(AppRoutes.acceptedBid, extra: accepted));
  }

  Future<void> _extend(AuctionBids data) async {
    final l10n = context.l10n;
    final cubit = context.read<AuctionBidsCubit>();
    final endsAt = await showExtendAuctionSheet(context, currentEnd: data.auction.endsAt);
    if (endsAt == null || !mounted) return;
    final ok = await cubit.extend(endsAt);
    if (!mounted) return;
    if (!ok) return _failed(cubit.state.errorMessage);
    showEtmamToast(
      context,
      title: l10n.auctionExtended,
      subtitle: l10n.auctionExtendedBody(DealsLabels.fullDate(endsAt)),
      icon: AppIcons.clock,
    );
  }

  Future<void> _end(AuctionBids data) async {
    final l10n = context.l10n;
    final cubit = context.read<AuctionBidsCubit>();
    final confirmed = await showEtmamConfirmSheet(
      context,
      icon: AppIcons.gavel,
      title: l10n.endAuctionTitle,
      body: l10n.endAuctionBody(data.auction.bidsCount),
      confirmLabel: l10n.endAuctionAction,
      cancelLabel: l10n.cancel,
    );
    if (!confirmed || !mounted) return;
    final ok = await cubit.end();
    if (!mounted) return;
    if (!ok) return _failed(cubit.state.errorMessage);
    showEtmamToast(
      context,
      title: l10n.auctionEndedToast,
      subtitle: l10n.auctionEndedToastBody(data.listing.title),
      icon: AppIcons.gavel,
    );
    context.pop();
  }

  void _failed(String? message) => showEtmamToast(context, title: message ?? context.l10n.genericError, icon: AppIcons.info);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<AuctionBidsCubit, DealDetailsState<AuctionBids>>(
      builder: (context, state) {
        final data = state.data;
        final cubit = context.read<AuctionBidsCubit>();
        return Scaffold(
          backgroundColor: AppColors.scaffold,
          body: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: DealHero(listing: data?.listing)),
              if (data == null)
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
                      EtmamFadeUpIn(child: _StatusCard(data: data)),
                      const SizedBox(height: 14),
                      EtmamFadeUpIn(
                        delay: const Duration(milliseconds: 60),
                        child: _BidsCard(
                          data: data,
                          expanded: _expanded,
                          collapsed: _collapsed,
                          onToggle: () => setState(() => _expanded = !_expanded),
                        ),
                      ),
                      if (!data.auction.ended && data.top != null) ...[
                        const SizedBox(height: 14),
                        DealNote(l10n.acceptNote),
                      ],
                      const SizedBox(height: 14),
                      DealButton(
                        label: l10n.viewFullProject,
                        icon: AppIcons.file,
                        style: DealButtonStyle.outline,
                        pill: false,
                        onTap: () => unawaited(context.push(AppRoutes.myAuction(data.auction.id))),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          bottomNavigationBar: data == null || data.auction.ended ? null : _bottomBar(data),
        );
      },
    );
  }

  Widget _bottomBar(AuctionBids data) {
    final l10n = context.l10n;
    final top = data.top;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [BoxShadow(color: AppColors.softShadow, blurRadius: 20, offset: Offset(0, -4))],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (top != null) ...[
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: _busy ? 0.6 : 1,
                  child: EtmamArrowPill(
                    label: l10n.acceptTopBid(CurrencyFormatter.format(top.amount, data.listing.country)),
                    onTap: _busy ? null : () => _accept(data),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              Row(
                children: [
                  Expanded(
                    child: _OutlineAction(
                      label: l10n.endAuctionAction,
                      color: AppColors.expired,
                      onTap: () => _end(data),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _OutlineAction(
                      label: l10n.extendAuctionAction,
                      color: AppColors.primary,
                      onTap: () => _extend(data),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.data});

  final AuctionBids data;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final auction = data.auction;
    String money(num amount) => CurrencyFormatter.format(amount, data.listing.country);
    return DealSectionCard(
      children: [
        Row(
          children: [
            DealStatusChip(
              chip: (label: l10n.yourAdChip, background: AppColors.lavender, ink: AppColors.primary),
              fontSize: 12,
            ),
            const SizedBox(width: 6),
            if (auction.ended)
              DealStatusChip(
                chip: (
                  label: l10n.auctionEndedAt(ArabicDate.dayMonth(auction.endsAt)),
                  background: AppColors.surfaceSoft,
                  ink: AppColors.textMuted,
                ),
                fontSize: 12,
              )
            else
              DealStatusChip(
                chip: (label: '${l10n.auctionLiveChip} •', background: AppColors.expiredSoft, ink: AppColors.expired),
                fontSize: 12,
              ),
          ],
        ),
        if (!auction.ended) AuctionCountdown(endsAt: auction.endsAt),
        DealBigNums(
          items: [
            if (auction.bidsCount == 0)
              (l10n.openingPriceLabel, money(auction.openingPrice), false)
            else
              (auction.sold ? l10n.acceptedBidLabel : l10n.highestBid, money(auction.highestBid), true),
            (l10n.bidsLabel, '${auction.bidsCount}', false),
            (l10n.biddersLabel, '${auction.biddersCount}', false),
          ],
        ),
      ],
    );
  }
}

class _BidsCard extends StatelessWidget {
  const _BidsCard({required this.data, required this.expanded, required this.collapsed, required this.onToggle});

  final AuctionBids data;
  final bool expanded;
  final int collapsed;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bids = data.bids;
    final visible = expanded ? bids : bids.take(collapsed).toList();
    final canToggle = bids.length > collapsed;
    return DealSectionCard(
      title: l10n.receivedBidsTitle(data.auction.bidsCount),
      trailing: canToggle
          ? GestureDetector(
              onTap: onToggle,
              behavior: HitTestBehavior.opaque,
              child: Text(
                expanded ? l10n.showLess : l10n.seeAll,
                style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.primary),
              ),
            )
          : null,
      children: [
        if (bids.isEmpty)
          Text(l10n.noAuctionsBody, style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted))
        else
          AnimatedSize(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: Column(
              children: [
                for (final (index, bid) in visible.indexed) ...[
                  if (index > 0) const SizedBox(height: 12),
                  BidRow(
                    bid: bid,
                    country: data.listing.country,
                    top: index == 0,
                    onChat: bid.bidderId == null ? null : () => DealsActions.chat(context, bid.bidderId),
                  ),
                ],
              ],
            ),
          ),
      ],
    );
  }
}

/// زر بحدود (زوايا 16) بأسفل الصفحة: «إنهاء السوم» أحمر و«تمديد السوم» بنفسجي.
class _OutlineAction extends StatelessWidget {
  const _OutlineAction({required this.label, required this.color, required this.onTap});

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withValues(alpha: 0.45), width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 13),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: color, height: 1.2),
          ),
        ),
      ),
    );
  }
}

/// مربع المبلغ بشيت القبول (DL02C-1).
class _AmountBox extends StatelessWidget {
  const _AmountBox({required this.amount, required this.caption});

  final String amount;
  final String caption;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const AppIcon(AppIcons.gavel, size: 18, color: AppColors.primary),
              const SizedBox(width: 8),
              Text(
                amount,
                style: AppTextStyles.h2.copyWith(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(caption, style: AppTextStyles.caption.copyWith(color: AppColors.textMuted)),
        ],
      ),
    );
  }
}
