import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/my_ads_cubit.dart';
import 'package:etmam/features/ads/presentation/my_ad_actions.dart';
import 'package:etmam/features/ads/presentation/my_ads_ui.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/my_bids_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL03 / DL03-1 ← DL03-4 / DL04 · إعلاناتي: فلاتر الحالة وكرت لكل إعلان.
class MyAdsTab extends StatelessWidget {
  const MyAdsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MyAdsCubit, MyAdsState>(
      builder: (context, state) {
        final cubit = context.read<MyAdsCubit>();
        final noAdsAtAll = state.status == LoadStatus.ready && state.count(MyAdsFilter.all) == 0;
        return RefreshIndicator(
          onRefresh: () => cubit.load(silent: true),
          child: ListView(
            padding: dealsListPadding(context),
            children: [
              if (!noAdsAtAll) ...[
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final filter in MyAdsFilter.values)
                      DealsFilterChip(
                        label: filter.label(l10n, state.count(filter)),
                        selected: state.filter == filter,
                        onTap: () => unawaited(cubit.setFilter(filter)),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              ...switch (state.status) {
                LoadStatus.loading => [
                  for (var index = 0; index < 3; index++) ...[
                    if (index > 0) const SizedBox(height: 12),
                    const _MyAdSkeleton(),
                  ],
                ],
                LoadStatus.failure => [
                  DealsMessage(
                    icon: AppIcons.store,
                    title: state.errorMessage ?? l10n.genericError,
                    action: l10n.retry,
                    onAction: cubit.load,
                  ),
                ],
                // DL04
                LoadStatus.ready when noAdsAtAll => [
                  DealsMessage(
                    icon: AppIcons.store,
                    title: l10n.noAdsTitle,
                    body: l10n.noAdsBody,
                    action: l10n.addFirstAd,
                    actionIcon: AppIcons.plus,
                    onAction: () => unawaited(context.push(AppRoutes.addListing)),
                  ),
                ],
                LoadStatus.ready when state.items.isEmpty => [
                  DealsMessage(icon: AppIcons.store, title: l10n.noAdsInFilter),
                ],
                LoadStatus.ready => [
                  for (final (index, ad) in state.items.indexed) ...[
                    if (index > 0) const SizedBox(height: 12),
                    EtmamFadeUpIn(
                      key: ValueKey('${state.filter.name}-${ad.id}'),
                      delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
                      child: MyAdCard(ad: ad),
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

/// كرت إعلان (DL03): أبيض بزوايا 22، حشوة 14، ومسافة 12.
class MyAdCard extends StatelessWidget {
  const MyAdCard({required this.ad, super.key});

  final MyAd ad;

  Future<void> _open(BuildContext context) async {
    final cubit = context.read<MyAdsCubit>();
    await context.push<void>(AppRoutes.myAd(ad.id), extra: ad);
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<MyAdsCubit>();
    String? error() => cubit.state.errorMessage;
    final price = ad.price;
    final priceText = price == null
        ? '–'
        : ad.priceUnit == null
        ? CurrencyFormatter.format(price, ad.country)
        : l10n.pricePerUnit(CurrencyFormatter.format(price, ad.country), ad.priceUnit!);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: () => _open(context),
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox.square(
                        dimension: 76,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            EtmamImage(ad.imageUrl),
                            if (ad.status == MyAdStatus.paused || ad.status == MyAdStatus.closed)
                              ColoredBox(color: AppColors.white.withValues(alpha: 0.35)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  ad.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink, height: 1.3),
                                ),
                              ),
                              const SizedBox(width: 8),
                              DealStatusChip(chip: ad.chip(l10n)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  ad.typeLabel(l10n),
                                  style: AppTextStyles.tiny.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  l10n.adMeta(ad.categoryLabel, '${ad.number}'),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.2),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Text(
                                  priceText,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title.copyWith(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                    height: 1.2,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Text(
                                ad.isRent ? l10n.rentLabel : l10n.priceLabel,
                                style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.4),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (ad.status != MyAdStatus.review) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _StatChip(icon: AppIcons.chat, value: ThousandsFormatter.format(ad.chats)),
                      const SizedBox(width: 6),
                      _StatChip(icon: AppIcons.eye, value: ThousandsFormatter.format(ad.views)),
                    ],
                  ),
                ],
                if (_note(l10n) case (final text, final background, final ink, final icon)?) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        AppIcon(icon, size: 15, color: ink),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(text, style: AppTextStyles.caption.copyWith(color: ink, height: 1.4)),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                _buttons(context, cubit, error),
              ],
            ),
          ),
        ),
      ),
    );
  }

  (String, Color, Color, String)? _note(AppLocalizations l10n) => switch (ad.status) {
    MyAdStatus.paused => (
      l10n.pausedNote,
      AppColors.paused.withValues(alpha: 0.1),
      AppColors.pausedInk,
      AppIcons.clock,
    ),
    MyAdStatus.review => (
      l10n.reviewNote,
      AppColors.secondary.withValues(alpha: 0.08),
      AppColors.noteInk,
      AppIcons.clock,
    ),
    MyAdStatus.active || MyAdStatus.closed => null,
  };

  Widget _buttons(BuildContext context, MyAdsCubit cubit, String? Function() error) {
    final l10n = context.l10n;
    return switch (ad.status) {
      MyAdStatus.active => Row(
        children: [
          Expanded(
            flex: 3,
            child: _AdButton(
              label: ad.isRent ? l10n.markRented : l10n.markSold,
              icon: AppIcons.check,
              primary: true,
              onTap: () =>
                  MyAdActions.markClosed(context, ad, run: () => cubit.setClosed(ad, closed: true), error: error),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: _AdButton(
              label: l10n.pauseAd,
              onTap: () => MyAdActions.pause(context, run: () => cubit.setPaused(ad, paused: true), error: error),
            ),
          ),
        ],
      ),
      MyAdStatus.paused => Row(
        children: [
          Expanded(
            flex: 3,
            child: _AdButton(
              label: l10n.reactivateAd,
              icon: AppIcons.eye,
              primary: true,
              gradient: true,
              onTap: () => MyAdActions.reactivate(context, run: () => cubit.setPaused(ad, paused: false), error: error),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: _AdButton(
              label: l10n.deleteAction,
              color: AppColors.expired,
              onTap: () => MyAdActions.delete(context, run: () => cubit.delete(ad), error: error),
            ),
          ),
        ],
      ),
      MyAdStatus.review => _AdButton(label: l10n.detailsAction, onTap: () => _open(context)),
      MyAdStatus.closed => Row(
        children: [
          Expanded(
            flex: 3,
            child: _AdButton(
              label: ad.isRent ? l10n.viewRentDetails : l10n.viewSaleDetails,
              onTap: () => _open(context),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            flex: 2,
            child: _AdButton(
              label: l10n.republishAd,
              primary: true,
              onTap: () => MyAdActions.republish(context, run: () => cubit.republish(ad), error: error),
            ),
          ),
        ],
      ),
    };
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.value});

  final String icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(10)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(icon, size: 13, color: AppColors.textMuted),
          const SizedBox(width: 4),
          Text(
            value,
            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink, height: 1.2),
          ),
        ],
      ),
    );
  }
}

/// أزرار الكرت (زوايا 12، 13 بولد): الأساسي بنفسجي (أو متدرّج)، والثانوي بحدود.
class _AdButton extends StatelessWidget {
  const _AdButton({
    required this.label,
    required this.onTap,
    this.icon,
    this.primary = false,
    this.gradient = false,
    this.color = AppColors.primary,
  });

  final String label;
  final VoidCallback onTap;
  final String? icon;
  final bool primary;
  final bool gradient;

  /// لون النص والحدود للزر الثانوي.
  final Color color;

  @override
  Widget build(BuildContext context) {
    final ink = primary ? AppColors.white : color;
    final radius = BorderRadius.circular(12);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: primary ? (gradient ? null : AppColors.verifiedBadge) : AppColors.white,
        gradient: primary && gradient ? AppColors.bubbleGradient : null,
        borderRadius: radius,
        border: primary ? null : Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon case final icon?) ...[AppIcon(icon, size: 14, color: ink), const SizedBox(width: 6)],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: ink,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MyAdSkeleton extends StatelessWidget {
  const _MyAdSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(22)),
      child: const Column(
        children: [
          Row(
            children: [
              EtmamSkeleton(width: 76, height: 76, radius: 16),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    EtmamSkeleton(width: 160, height: 15, radius: 7),
                    SizedBox(height: 8),
                    EtmamSkeleton(width: 110, height: 12, radius: 6),
                    SizedBox(height: 10),
                    EtmamSkeleton(width: 90, height: 15, radius: 7),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          EtmamSkeleton(height: 42, radius: 12),
        ],
      ),
    );
  }
}
