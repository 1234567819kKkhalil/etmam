import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/presentation/cubit/trade_details_cubit.dart';
import 'package:etmam/features/agencies/presentation/trade_actions.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_details_widgets.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// VD-PD01 · تفاصيل منتج جملة.
class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TradeDetailsCubit<WholesaleProduct>, TradeDetailsState<WholesaleProduct>>(
      builder: (context, state) {
        final cubit = context.read<TradeDetailsCubit<WholesaleProduct>>();
        final product = state.item;
        return TradeDetailsScaffold(
          images: product?.images ?? const [],
          status: state.status,
          errorMessage: state.errorMessage,
          onRetry: cubit.load,
          saved: state.saved,
          onSave: cubit.toggleSaved,
          cards: product == null ? null : _cards(context, product),
          bottomBar: product == null
              ? null
              : TradeContactBar(
                  label: context.l10n.tradeRequestQuote,
                  onChat: () => TradeActions.chat(context, product.seller),
                  onWhatsApp: () => TradeActions.whatsApp(context, product.seller, title: product.name),
                ),
        );
      },
    );
  }

  List<Widget> _cards(BuildContext context, WholesaleProduct product) {
    final l10n = context.l10n;
    final price = CurrencyFormatter.format(product.price, product.country);
    final minOrder = '${product.minOrder} ${product.unit}';
    final pack = product.packContent;
    final delivery = product.delivery;
    final preparation = product.preparation;
    return [
      TradeTitleCard(
        badges: [
          TradeBadge.primary(label: l10n.tradeWholesale),
          TradeBadge.lavender(label: product.category.label(l10n)),
        ],
        title: product.name,
        subtitle: TradeSubtitle(product.supplier),
        footer: TradePriceBlock(price: price, unit: product.unit, minOrder: minOrder),
      ),
      TradeSellerCard(
        seller: product.seller,
        onChat: () => TradeActions.chat(context, product.seller),
        onProfile: () => TradeActions.openProfile(context, product.seller),
      ),
      TradeDescriptionCard(
        title: l10n.tradeShortDescription,
        note: l10n.tradeFromAdvertiser,
        text: product.description,
      ),
      TradeInfoCard(
        title: l10n.tradeProductInfo,
        items: [
          TradeInfoItem(icon: AppIcons.factory, label: l10n.tradeProductName, value: product.name),
          TradeInfoItem(icon: AppIcons.factory, label: l10n.tradeSupplier, value: product.supplier),
          TradeInfoItem(
            icon: product.category.icon,
            label: l10n.tradeProductsCategory,
            value: product.category.label(l10n),
          ),
          if (pack != null) TradeInfoItem(icon: AppIcons.list, label: l10n.tradePackContent, value: pack),
          TradeInfoItem(
            icon: AppIcons.coins,
            label: l10n.tradeWholesalePrice,
            value: '$price / ${product.unit}',
            highlight: true,
          ),
          TradeInfoItem(icon: AppIcons.file, label: l10n.tradeMinOrderQuantity, value: minOrder),
          TradeInfoItem(
            leading: CountryFlagBadge(country: product.country, size: 22),
            label: l10n.tradeLocation,
            value: tradeLocation(product.city, product.country),
          ),
          if (delivery != null) TradeInfoItem(icon: AppIcons.truck, label: l10n.tradeDelivery, value: delivery),
          if (preparation != null)
            TradeInfoItem(icon: AppIcons.clock, label: l10n.tradePreparation, value: preparation),
        ],
      ),
    ];
  }
}
