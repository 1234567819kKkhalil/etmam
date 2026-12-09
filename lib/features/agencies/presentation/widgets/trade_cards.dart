import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:flutter/material.dart';

/// كرت وكالة (VD01): صورة 176، شارة الحصرية، والتغطية ونوع الوكالة بالشريط.
class AgencyCard extends StatelessWidget {
  const AgencyCard({
    required this.agency,
    required this.saved,
    required this.onSave,
    required this.onOpen,
    required this.onContact,
    super.key,
  });

  final Agency agency;
  final bool saved;
  final VoidCallback onSave;
  final VoidCallback onOpen;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final type = agency.type.label(l10n);
    return TradeListingCard(
      image: agency.coverImage,
      mediaHeight: 176,
      category: agency.category.label(l10n),
      saved: saved,
      onSave: onSave,
      onOpen: onOpen,
      bottomStart: agency.type == AgencyType.exclusive ? TradeImageChip.orange(type) : TradeImageChip.gradient(type),
      bottomEnd: TradeImageChip.dark(tradeLocation(agency.city, agency.country), flag: agency.country),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TradeCardHead(
            icon: AppIcons.handshake,
            title: agency.name,
            subtitle: agency.owner,
            verified: agency.seller.verified,
          ),
          const SizedBox(height: 12),
          TradeInfoStrip(
            items: [
              (icon: AppIcons.globe, value: agency.coverage, label: l10n.tradeCoverageArea),
              (icon: AppIcons.shield, value: type, label: l10n.tradeAgencyType),
            ],
          ),
          const SizedBox(height: 12),
          TradeCardActions(primaryLabel: l10n.tradeContactAgent, onPrimary: onContact, onDetails: onOpen),
        ],
      ),
    );
  }
}

/// كرت موزّع (VD02): «موثّق» أو «جديد»، والتغطية والأسطول ونقاط البيع.
class DistributorCard extends StatelessWidget {
  const DistributorCard({
    required this.distributor,
    required this.saved,
    required this.onSave,
    required this.onOpen,
    required this.onContact,
    super.key,
  });

  final Distributor distributor;
  final bool saved;
  final VoidCallback onSave;
  final VoidCallback onOpen;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TradeListingCard(
      image: distributor.coverImage,
      mediaHeight: 176,
      category: distributor.category.label(l10n),
      saved: saved,
      onSave: onSave,
      onOpen: onOpen,
      bottomStart: distributor.verified
          ? TradeImageChip.gradient(l10n.tradeVerified)
          : TradeImageChip.orange(l10n.tradeNew),
      bottomEnd: TradeImageChip.dark(tradeLocation(distributor.city, distributor.country), flag: distributor.country),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TradeCardHead(
            icon: AppIcons.truck,
            title: distributor.name,
            subtitle: distributor.type.label(l10n),
            verified: distributor.verified,
          ),
          const SizedBox(height: 12),
          TradeInfoStrip(
            items: [
              (icon: AppIcons.globe, value: distributor.coverage, label: l10n.tradeCoverage),
              (icon: AppIcons.truck, value: l10n.tradeFleetShort(distributor.fleet), label: l10n.tradeFleet),
              (icon: AppIcons.store, value: '+${distributor.salesPoints}', label: l10n.tradeSalesPoints),
            ],
          ),
          const SizedBox(height: 12),
          TradeCardActions(primaryLabel: l10n.tradeContactDistributor, onPrimary: onContact, onDetails: onOpen),
        ],
      ),
    );
  }
}

/// كرت منتج جملة (VD03): صورة 200، السعر بالبرتقالي وأقل طلب.
class WholesaleProductCard extends StatelessWidget {
  const WholesaleProductCard({
    required this.product,
    required this.saved,
    required this.onSave,
    required this.onOpen,
    required this.onContact,
    super.key,
  });

  final WholesaleProduct product;
  final bool saved;
  final VoidCallback onSave;
  final VoidCallback onOpen;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TradeListingCard(
      image: product.coverImage,
      mediaHeight: 200,
      category: product.category.label(l10n),
      saved: saved,
      onSave: onSave,
      onOpen: onOpen,
      bottomStart: TradeImageChip.gradient(l10n.tradeWholesale),
      bottomEnd: TradeImageChip.dark(tradeLocation(product.city, product.country), flag: product.country),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: TradeStyle.bold(15)),
          const SizedBox(height: 6),
          Row(
            children: [
              const AppIcon(AppIcons.factory, size: 13, color: AppColors.textMuted),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  product.supplier,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TradeStyle.medium(12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
            child: Row(
              children: [
                Flexible(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(text: CurrencyFormatter.format(product.price, product.country)),
                        TextSpan(text: ' / ${product.unit}', style: TradeStyle.medium(11)),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TradeStyle.bold(17, color: AppColors.secondary),
                  ),
                ),
                const SizedBox(width: 8),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    l10n.tradeMinOrderShort('${product.minOrder} ${product.unit}'),
                    style: TradeStyle.bold(11, color: AppColors.primary),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TradeCardActions(primaryLabel: l10n.tradeRequestQuote, onPrimary: onContact, onDetails: onOpen),
        ],
      ),
    );
  }
}
