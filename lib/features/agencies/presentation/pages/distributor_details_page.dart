import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:etmam/features/agencies/presentation/trade_actions.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_details_widgets.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// VD-DD01 · تفاصيل موزّع.
class DistributorDetailsPage extends StatelessWidget {
  const DistributorDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeDetailsCubit<Distributor>, TradeDetailsState<Distributor>>(
      builder: (context, state) {
        final cubit = context.read<TradeDetailsCubit<Distributor>>();
        final distributor = state.item;
        return TradeDetailsScaffold(
          images: distributor?.images ?? const [],
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          saved: state.saved,
          onSave: cubit.toggleSaved,
          cards: distributor == null ? null : _cards(context, distributor),
          bottomBar: distributor == null
              ? null
              : TradeContactBar(
                  label: context.l10n.tradeContactDistributor,
                  onChat: () => TradeActions.chat(context, distributor.seller),
                  onWhatsApp: () => TradeActions.whatsApp(context, distributor.seller, title: distributor.name),
                ),
        );
      },
    );
  }

  List<Widget> _cards(BuildContext context, Distributor distributor) {
    final l10n = context.l10n;
    final type = distributor.type.label(l10n);
    final exclusive = distributor.type == DistributionType.exclusive;
    return [
      TradeTitleCard(
        badges: [
          if (exclusive) TradeBadge.orange(label: type) else TradeBadge.primary(label: type),
          TradeBadge.lavender(label: distributor.category.label(l10n)),
        ],
        title: distributor.name,
        subtitle: TradeSubtitle(
          l10n.tradeDistributorSince(distributor.approved ? 'approved' : 'other', '${distributor.foundedYear}'),
          verified: distributor.verified,
        ),
      ),
      TradeSellerCard(
        seller: distributor.seller,
        onChat: () => TradeActions.chat(context, distributor.seller),
        onProfile: () => TradeActions.openProfile(context, distributor.seller),
      ),
      TradeDescriptionCard(
        title: l10n.tradeShortDescription,
        note: l10n.tradeFromAdvertiser,
        text: distributor.description,
      ),
      distributorInfoCard(context, distributor),
    ];
  }
}

/// «بيانات الموزّع» (VD-DS01، وكمان بإعلان صاحب التوزيع DL00-1).
TradeInfoCard distributorInfoCard(BuildContext context, Distributor distributor) {
  final l10n = context.l10n;
  final type = distributor.type.label(l10n);
  final exclusive = distributor.type == DistributionType.exclusive;
  return TradeInfoCard(
    title: l10n.tradeDistributorInfo,
    items: [
      TradeInfoItem(icon: AppIcons.truck, label: l10n.tradeDistributorName, value: distributor.name),
      TradeInfoItem(icon: AppIcons.briefcase, label: l10n.tradeCompanyOwner, value: distributor.company),
      TradeInfoItem(
        icon: AppIcons.shield,
        label: l10n.tradeDistributionType,
        value: type,
        tag: exclusive ? AppColors.secondary : AppColors.primary,
      ),
      TradeInfoItem(
        icon: distributor.category.icon,
        label: l10n.tradeDistributionCategory,
        value: distributor.category.label(l10n),
      ),
      TradeInfoItem(
        leading: CountryFlagBadge(country: distributor.country, size: 22),
        label: l10n.tradeLocation,
        value: tradeLocation(distributor.city, distributor.country),
      ),
      TradeInfoItem(icon: AppIcons.globe, label: l10n.tradeCoverageAreas, value: distributor.coverage),
      TradeInfoItem(icon: AppIcons.truck, label: l10n.tradeFleetLong, value: l10n.tradeFleetValue(distributor.fleet)),
      TradeInfoItem(
        icon: AppIcons.store,
        label: l10n.tradeSalesPoints,
        value: l10n.tradeSalesPointsValue(distributor.salesPoints),
        highlight: true,
      ),
      TradeInfoItem(icon: AppIcons.clock, label: l10n.tradeFoundedYear, value: '${distributor.foundedYear}'),
    ],
  );
}
