import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:etmam/features/agencies/presentation/trade_actions.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_details_widgets.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// VD-D01 ← VD-D04 · تفاصيل وكالة (حصرية أو غير حصرية).
class AgencyDetailsPage extends StatelessWidget {
  const AgencyDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeDetailsCubit<Agency>, TradeDetailsState<Agency>>(
      builder: (context, state) {
        final cubit = context.read<TradeDetailsCubit<Agency>>();
        final agency = state.item;
        return TradeDetailsScaffold(
          images: agency?.images ?? const [],
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          saved: state.saved,
          onSave: cubit.toggleSaved,
          cards: agency == null ? null : _agencyCards(context, agency),
          bottomBar: agency == null
              ? null
              : TradeContactBar(
                  label: context.l10n.tradeContactAgent,
                  onChat: () => TradeActions.chat(context, agency.seller),
                  onWhatsApp: () => TradeActions.whatsApp(context, agency.seller, title: agency.name),
                ),
        );
      },
    );
  }
}

List<Widget> _agencyCards(BuildContext context, Agency agency) {
  final l10n = context.l10n;
  final exclusive = agency.type == AgencyType.exclusive;
  final type = agency.type.label(l10n);
  return [
    TradeTitleCard(
      badges: [
        if (exclusive) TradeBadge.orange(label: type) else TradeBadge.primary(label: type),
        TradeBadge.lavender(label: agency.category.label(l10n)),
      ],
      title: agency.name,
      subtitle: TradeSubtitle(agency.owner),
    ),
    TradeSellerCard(
      seller: agency.seller,
      onChat: () => TradeActions.chat(context, agency.seller),
      onProfile: () => TradeActions.openProfile(context, agency.seller),
    ),
    TradeDescriptionCard(title: l10n.tradeShortDescription, note: l10n.tradeFromAdvertiser, text: agency.description),
    agencyInfoCard(context, agency),
  ];
}

/// «بيانات الوكالة» (VD-D01، وكمان بإعلان صاحب الوكالة DL00-1).
TradeInfoCard agencyInfoCard(BuildContext context, Agency agency) {
  final l10n = context.l10n;
  final exclusive = agency.type == AgencyType.exclusive;
  final type = agency.type.label(l10n);
  final capital = agency.capitalFrom;
  return TradeInfoCard(
    title: l10n.tradeAgencyInfo,
    items: [
      TradeInfoItem(icon: AppIcons.handshake, label: l10n.tradeAgencyName, value: agency.name),
      TradeInfoItem(icon: AppIcons.briefcase, label: l10n.tradeCompanyOwner, value: agency.owner),
      TradeInfoItem(icon: agency.category.icon, label: l10n.tradeAgencyCategory, value: agency.category.label(l10n)),
      TradeInfoItem(
        icon: AppIcons.shield,
        label: l10n.tradeAgencyType,
        value: type,
        tag: exclusive ? AppColors.secondary : AppColors.primary,
      ),
      TradeInfoItem(
        leading: CountryFlagBadge(country: agency.country, size: 22),
        label: l10n.tradeLocation,
        value: tradeLocation(agency.city, agency.country),
      ),
      TradeInfoItem(icon: AppIcons.globe, label: l10n.tradeRequiredCoverage, value: agency.coverage),
      TradeInfoItem(
        icon: AppIcons.coins,
        label: l10n.tradeRequiredCapital,
        value: capital == null ? l10n.negotiable : l10n.tradeFrom(CurrencyFormatter.format(capital, agency.country)),
        highlight: true,
      ),
    ],
  );
}
