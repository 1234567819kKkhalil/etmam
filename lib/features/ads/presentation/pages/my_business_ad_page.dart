import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_pill_button.dart';
import 'package:etmam/core/widgets/etmam_toast.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/presentation/cubit/business_ads_cubits.dart';
import 'package:etmam/features/ads/presentation/my_ad_actions.dart';
import 'package:etmam/features/ads/presentation/widgets/add_ad_form_widgets.dart';
import 'package:etmam/features/ads/presentation/widgets/business_ads_tab.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/presentation/pages/agency_details_page.dart';
import 'package:etmam/features/agencies/presentation/pages/distributor_details_page.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_details_widgets.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/presentation/pages/factory_details_page.dart';
import 'package:etmam/features/industries/presentation/widgets/industry_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// DL00-1 · صاحب الحساب التجاري فاتح إعلانه: نفس صفحة التفاصيل اللي بيشوفها التاجر،
/// بس بدل كرت المعلن كرت الحالة (المفتاح والأرقام)، وتحت «تعديل الإعلان» و«توقيف» و«حذف».
class MyBusinessAdPage extends StatelessWidget {
  const MyBusinessAdPage({required this.kind, super.key});

  /// نص «ظاهر للتجار بقسم …» حسب الحساب (المنتجات نفس الموزّع).
  final BusinessKind kind;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<BusinessAdCubit, BusinessAd>(
      builder: (context, ad) {
        final cubit = context.read<BusinessAdCubit>();
        String? error() => cubit.errorMessage;

        Future<void> setPaused({required bool paused}) async {
          if (paused) {
            await MyAdActions.pause(context, run: () => cubit.setPaused(paused: true), error: error);
          } else {
            await MyAdActions.reactivate(context, run: () => cubit.setPaused(paused: false), error: error);
          }
        }

        Future<void> delete() async {
          final deleted = await MyAdActions.delete(context, run: cubit.delete, error: error);
          if (deleted && context.mounted) context.pop();
        }

        final isFactory = ad is FactoryAd;
        return TradeDetailsScaffold(
          images: ad.images,
          status: LoadStatus.ready,
          onRetry: () async {},
          galleryHeight: isFactory ? 300 : 320,
          showDots: !isFactory,
          cards: _cards(context, ad, onToggle: (active) => unawaited(setPaused(paused: !active))),
          bottomBar: _OwnerBar(
            active: ad.isActive,
            onEdit: () => showEtmamToast(context, title: l10n.comingSoon, icon: AppIcons.info),
            onTogglePause: () => unawaited(setPaused(paused: ad.isActive)),
            onDelete: () => unawaited(delete()),
          ),
        );
      },
    );
  }

  List<Widget> _cards(BuildContext context, BusinessAd ad, {required ValueChanged<bool> onToggle}) {
    final l10n = context.l10n;
    final status = _StatusCard(ad: ad, kind: kind, onToggle: onToggle);
    return switch (ad) {
      AgencyAd(:final agency) => [
        TradeTitleCard(
          badges: [
            TradeBadge.lavender(label: agency.category.label(l10n)),
            if (agency.type == AgencyType.exclusive)
              TradeBadge.orange(label: agency.type.label(l10n))
            else
              TradeBadge.primary(label: agency.type.label(l10n)),
          ],
          title: agency.name,
          subtitle: TradeSubtitle(agency.owner),
        ),
        status,
        TradeDescriptionCard(
          title: l10n.tradeShortDescription,
          note: l10n.tradeFromAdvertiser,
          text: agency.description,
        ),
        agencyInfoCard(context, agency),
      ],
      DistributorAd(:final distributor) => [
        TradeTitleCard(
          badges: [
            TradeBadge.lavender(label: distributor.category.label(l10n)),
            if (distributor.type == DistributionType.exclusive)
              TradeBadge.orange(label: distributor.type.label(l10n))
            else
              TradeBadge.primary(label: distributor.type.label(l10n)),
          ],
          title: distributor.name,
          subtitle: TradeSubtitle(
            l10n.tradeDistributorSince(distributor.approved ? 'approved' : 'other', '${distributor.foundedYear}'),
            verified: distributor.verified,
          ),
        ),
        status,
        TradeDescriptionCard(
          title: l10n.tradeShortDescription,
          note: l10n.tradeFromAdvertiser,
          text: distributor.description,
        ),
        distributorInfoCard(context, distributor),
      ],
      FactoryAd(:final factory) => [
        TradeTitleCard(
          badges: [
            TradeBadge.lavender(label: l10n.industryMadeInSaudi, flag: Country.saudi),
            TradeBadge.orange(label: l10n.industrySuppliesKuwait, flag: Country.kuwait),
            TradeBadge.lavender(label: factory.industry.label(l10n)),
          ],
          title: factory.name,
          subtitle: TradeSubtitle(
            factory.verified ? l10n.industryVerifiedFactory(factoryLocation(factory)) : factoryLocation(factory),
            verified: factory.verified,
          ),
        ),
        status,
        factoryInfoCard(context, factory),
        TradeDescriptionCard(title: l10n.industryAbout, text: factory.about),
      ],
    };
  }
}

/// «الإعلان نشط» + «ظاهر للتجار بقسم الوكالات · منشور من 12 يوم» + المفتاح، وتحتهم الأرقام.
class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.ad, required this.kind, required this.onToggle});

  final BusinessAd ad;
  final BusinessKind kind;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final days = DateTime.now().difference(ad.postedAt).inDays.clamp(0, 9999);
    return TradeDetailsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ad.isActive ? l10n.businessAdLiveTitle : l10n.businessAdPausedTitle,
                      style: TradeStyle.bold(14.5),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.businessAdVisibleBody(kind.apiValue, l10n.businessAdPostedDays(days)),
                      style: TradeStyle.medium(11.5),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              AddAdSwitch(
                value: ad.isActive,
                semanticLabel: l10n.businessAdLiveTitle,
                onChanged: (value) {
                  unawaited(HapticFeedback.selectionClick());
                  onToggle(value);
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          BusinessAdStats(ad: ad, large: true),
        ],
      ),
    );
  }
}

/// الشريط تحت: «تعديل الإعلان» بالتدرّج، «توقيف» بنفسجي فاتح، و«حذف» برتقالي 10%.
class _OwnerBar extends StatelessWidget {
  const _OwnerBar({required this.active, required this.onEdit, required this.onTogglePause, required this.onDelete});

  final bool active;
  final VoidCallback onEdit;
  final VoidCallback onTogglePause;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: EdgeInsetsDirectional.fromSTEB(16, 12, 16, 12 + MediaQuery.paddingOf(context).bottom.clamp(16, 40)),
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: AppColors.primaryInk.withValues(alpha: 0.08), blurRadius: 20, offset: const Offset(0, -6)),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: EtmamPillButton(
              label: l10n.businessAdEdit,
              onPressed: onEdit,
              iconAsset: AppIcons.edit,
              labelStyle: TradeStyle.bold(15.5, color: AppColors.white),
            ),
          ),
          const SizedBox(width: 8),
          _SquareAction(
            width: 90,
            icon: active ? AppIcons.clock : AppIcons.eye,
            label: active ? l10n.businessAdPause : l10n.businessAdActivate,
            color: AppColors.primary,
            background: AppColors.lavender,
            onTap: onTogglePause,
          ),
          const SizedBox(width: 8),
          _SquareAction(
            width: 70,
            icon: AppIcons.trash,
            label: l10n.deleteAction,
            color: AppColors.secondary,
            background: AppColors.secondary.withValues(alpha: 0.1),
            onTap: onDelete,
          ),
        ],
      ),
    );
  }
}

class _SquareAction extends StatelessWidget {
  const _SquareAction({
    required this.width,
    required this.icon,
    required this.label,
    required this.color,
    required this.background,
    required this.onTap,
  });

  final double width;
  final String icon;
  final String label;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          width: width,
          height: 58,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(icon, size: 18, color: color),
              const SizedBox(height: 4),
              Text(label, style: TradeStyle.bold(11.5, color: color)),
            ],
          ),
        ),
      ),
    );
  }
}
