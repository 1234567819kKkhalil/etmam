import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/l10n/generated/app_localizations.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ads_cubits.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/my_bids_tab.dart';
import 'package:etmam/features/industries/presentation/widgets/industry_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL00 · «إعلانات الوكالة / الموزّع / المصنع»: فلتر «نشطة / موقوفة» وكرت لكل إعلان.
class BusinessAdsTab extends StatelessWidget {
  const BusinessAdsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<MyBusinessAdsCubit, BusinessAdsState>(
      builder: (context, state) {
        final cubit = context.read<MyBusinessAdsCubit>();
        final noAdsAtAll =
            state.status == LoadStatus.ready && BusinessAdStatus.values.every((status) => state.count(status) == 0);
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
                    for (final status in BusinessAdStatus.values)
                      DealsFilterChip(
                        label: l10n.businessAdsFilter(status.apiValue, state.count(status)),
                        selected: state.filter == status,
                        onTap: () => unawaited(cubit.setFilter(status)),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              ...switch (state.status) {
                LoadStatus.loading => [
                  for (var index = 0; index < 2; index++) ...[
                    if (index > 0) const SizedBox(height: 10),
                    const EtmamSkeleton(height: 330, radius: 22),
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
                    if (index > 0) const SizedBox(height: 10),
                    EtmamFadeUpIn(
                      key: ValueKey('${state.filter.name}-${ad.id}'),
                      delay: Duration(milliseconds: 40 * index.clamp(0, 6)),
                      child: BusinessAdCard(ad: ad),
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

/// كرت DL00: صورة 150 بشارة الحالة والنوع، الاسم والسطر تحته، الأرقام، و«تفاصيل الإعلان» / «تعديل».
class BusinessAdCard extends StatelessWidget {
  const BusinessAdCard({required this.ad, super.key});

  final BusinessAd ad;

  Future<void> _open(BuildContext context) async {
    final cubit = context.read<MyBusinessAdsCubit>();
    await context.push<void>(AppRoutes.myBusinessAd(ad.id), extra: ad);
    if (!cubit.isClosed) unawaited(cubit.load(silent: true));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (typeLabel, typeColor) = businessAdTypeChip(l10n, ad);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: TradeStyle.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: () => _open(context),
            child: SizedBox(
              height: 150,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  EtmamImage(ad.coverImage),
                  IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [AppColors.ink.withValues(alpha: 0), AppColors.ink.withValues(alpha: 0.55)],
                        ),
                      ),
                    ),
                  ),
                  PositionedDirectional(top: 12, start: 12, child: BusinessAdStatusChip(status: ad.status)),
                  PositionedDirectional(
                    bottom: 12,
                    start: 12,
                    child: _ImageChip(label: typeLabel, color: typeColor),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 12, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(ad.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TradeStyle.bold(15)),
                const SizedBox(height: 4),
                Text(
                  businessAdSubtitle(l10n, ad),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TradeStyle.medium(12),
                ),
                const SizedBox(height: 10),
                BusinessAdStats(ad: ad),
                const SizedBox(height: 10),
                SizedBox(
                  height: 42,
                  child: Row(
                    children: [
                      Expanded(
                        child: _PillButton(
                          label: l10n.businessAdDetails,
                          gradient: TradeStyle.gradient,
                          textColor: AppColors.white,
                          onTap: () => _open(context),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(
                        width: 104,
                        child: _PillButton(
                          label: l10n.editAd,
                          icon: AppIcons.edit,
                          color: AppColors.lavender,
                          textColor: AppColors.primary,
                          onTap: () => showEtmamToast(context, title: l10n.comingSoon, icon: AppIcons.info),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// «نشط» بالتدرّج مع صح، أو «موقف مؤقت» برتقالي مع ساعة (r12، 11 بولد).
class BusinessAdStatusChip extends StatelessWidget {
  const BusinessAdStatusChip({required this.status, super.key});

  final BusinessAdStatus status;

  @override
  Widget build(BuildContext context) {
    final active = status == BusinessAdStatus.active;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        gradient: active ? TradeStyle.gradient : null,
        color: active ? null : AppColors.secondary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppIcon(active ? AppIcons.check : AppIcons.clock, size: 11, color: AppColors.white),
          const SizedBox(width: 4),
          Text(
            active ? context.l10n.adStatusActive : context.l10n.adStatusPaused,
            style: TradeStyle.bold(11, color: AppColors.white),
          ),
        ],
      ),
    );
  }
}

/// الشريط الرمادي: مشاهدة، محادثة، حفظ (بدون فواصل). [large] = كرت الحالة بالتفاصيل.
class BusinessAdStats extends StatelessWidget {
  const BusinessAdStats({required this.ad, super.key, this.large = false});

  final BusinessAd ad;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = [
      (AppIcons.eye, ad.views, l10n.businessAdStatViews),
      (AppIcons.chat, ad.chats, l10n.businessAdStatChats),
      (AppIcons.heart, ad.saves, l10n.businessAdStatSaves),
    ];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          for (final (icon, value, label) in items)
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppIcon(icon, size: large ? 14 : 13, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text(ThousandsFormatter.format(value), style: TradeStyle.bold(large ? 13.5 : 13)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(label, style: TradeStyle.medium(large ? 11 : 10.5)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// شيب النوع تحت الصورة: «حصرية» برتقالي، والباقي بنفسجي.
(String, Color) businessAdTypeChip(AppLocalizations l10n, BusinessAd ad) => switch (ad) {
  AgencyAd(:final agency) => (
    agency.type.label(l10n),
    agency.type == AgencyType.exclusive ? AppColors.secondary : AppColors.primary,
  ),
  DistributorAd(:final distributor) => (l10n.businessAdDistributionShort(distributor.type.apiValue), AppColors.primary),
  FactoryAd() => (l10n.industryMadeInSaudi, AppColors.primary),
};

/// «منتجات الأطفال · الرياض · السعودية» / «موزّع جملة · الرياض، القصيم» / «المياه والمشروبات · أبها · يورّد للكويت».
String businessAdSubtitle(AppLocalizations l10n, BusinessAd ad) => switch (ad) {
  AgencyAd(:final agency) => '${agency.category.label(l10n)} · ${tradeLocation(agency.city, agency.country)}',
  DistributorAd(:final distributor) =>
    '${l10n.businessAdDistributionShort(distributor.type.apiValue)} · ${distributor.coverage}',
  FactoryAd(:final factory) => '${factory.industry.label(l10n)} · ${factory.city} · ${l10n.industrySuppliesKuwait}',
};

class _ImageChip extends StatelessWidget {
  const _ImageChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(label, style: TradeStyle.bold(11, color: color)),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.textColor,
    required this.onTap,
    this.icon,
    this.color,
    this.gradient,
  });

  final String label;
  final String? icon;
  final Color? color;
  final Gradient? gradient;
  final Color textColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    return DecoratedBox(
      decoration: BoxDecoration(color: color, gradient: gradient, borderRadius: BorderRadius.circular(21)),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(21),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[AppIcon(icon, size: 14, color: textColor), const SizedBox(width: 6)],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TradeStyle.bold(13, color: textColor),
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
