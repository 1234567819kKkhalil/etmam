import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:etmam/features/agencies/presentation/trade_actions.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_details_widgets.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/presentation/widgets/industry_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// SI02 · تفاصيل مصنع سعودي.
class FactoryDetailsPage extends StatelessWidget {
  const FactoryDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeDetailsCubit<SaudiFactory>, TradeDetailsState<SaudiFactory>>(
      builder: (context, state) {
        final cubit = context.read<TradeDetailsCubit<SaudiFactory>>();
        final factory = state.item;
        return TradeDetailsScaffold(
          images: factory?.images ?? const [],
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          galleryHeight: 300,
          showDots: false,
          cards: factory == null ? null : _cards(context, factory),
          bottomBar: factory == null
              ? null
              : TradeContactBar(
                  label: context.l10n.tradeChatContact,
                  onChat: () => TradeActions.chat(context, factory.seller),
                  onWhatsApp: () => TradeActions.whatsApp(context, factory.seller, title: factory.name),
                ),
        );
      },
    );
  }

  List<Widget> _cards(BuildContext context, SaudiFactory factory) {
    final l10n = context.l10n;
    final location = factoryLocation(factory);
    return [
      TradeTitleCard(
        badges: [
          TradeBadge.lavender(label: factory.industry.label(l10n)),
          TradeBadge.orange(label: l10n.industrySuppliesKuwait, flag: Country.kuwait),
          TradeBadge.lavender(label: l10n.industryMadeInSaudi, flag: Country.saudi),
        ],
        title: factory.name,
        subtitle: TradeSubtitle(
          factory.verified ? l10n.industryVerifiedFactory(location) : location,
          verified: factory.verified,
        ),
      ),
      TradeSellerCard(
        seller: factory.seller,
        onChat: () => TradeActions.chat(context, factory.seller),
        onProfile: () => TradeActions.openProfile(context, factory.seller),
      ),
      TradeDescriptionCard(title: l10n.industryAbout, text: factory.about),
      factoryInfoCard(context, factory),
    ];
  }
}

/// «معلومات المصنع» (SI02، وكمان بإعلان صاحب المصنع DL00-1).
TradeInfoCard factoryInfoCard(BuildContext context, SaudiFactory factory) {
  final l10n = context.l10n;
  final location = factoryLocation(factory);
  return TradeInfoCard(
    title: l10n.industryInfo,
    compact: true,
    items: [
      TradeInfoItem(icon: AppIcons.factory, label: l10n.industryFactoryName, value: factory.name),
      TradeInfoItem(icon: factory.industry.icon, label: l10n.industryType, value: factory.industry.label(l10n)),
      TradeInfoItem(
        leading: const CountryFlagBadge(country: Country.saudi, size: 22),
        label: l10n.industryPlace,
        value: location,
      ),
      TradeInfoItem(icon: AppIcons.store, label: l10n.industrySells, value: factory.sells),
      TradeInfoItem(icon: AppIcons.truck, label: l10n.industryLeadTime, value: factory.leadTime, highlight: true),
    ],
  );
}

/// «أبها · السعودية».
String factoryLocation(SaudiFactory factory) => '${factory.city} · ${Country.saudi.nameAr}';
