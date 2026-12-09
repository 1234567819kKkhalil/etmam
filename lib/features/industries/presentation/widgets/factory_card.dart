import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/presentation/widgets/industry_labels.dart';
import 'package:flutter/material.dart';

/// كرت مصنع سعودي (SI01): صورة 180، «صنع في السعودية» و«يورّد للكويت»، والوصف.
class FactoryCard extends StatelessWidget {
  const FactoryCard({
    required this.factory,
    required this.saved,
    required this.onSave,
    required this.onOpen,
    required this.onContact,
    super.key,
  });

  final SaudiFactory factory;
  final bool saved;
  final VoidCallback onSave;
  final VoidCallback onOpen;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TradeListingCard(
      image: factory.coverImage,
      mediaHeight: 180,
      category: factory.industry.label(l10n),
      saved: saved,
      onSave: onSave,
      onOpen: onOpen,
      bottomStart: TradeImageChip.dark(l10n.industryMadeInSaudi, flag: Country.saudi, alpha: 0.45),
      bottomEnd: TradeImageChip.orange(l10n.industrySuppliesKuwait, flag: Country.kuwait),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TradeCardHead(
            icon: AppIcons.factory,
            title: factory.name,
            subtitle: l10n.industryFactoryLocation(factory.city),
            verified: factory.verified,
          ),
          const SizedBox(height: 12),
          Text(
            factory.summary,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TradeStyle.medium(
              12.5,
              color: AppColors.textBody,
            ).copyWith(fontWeight: FontWeight.w400, height: 20 / 12.5),
          ),
          const SizedBox(height: 12),
          TradeCardActions(primaryLabel: l10n.tradeChatContact, onPrimary: onContact, onDetails: onOpen),
        ],
      ),
    );
  }
}

/// «من المصنع السعودي للتاجر الكويتي» بالتدرّج مع العلمين.
class TradeChannelNote extends StatelessWidget {
  const TradeChannelNote({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(gradient: TradeStyle.gradient, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.industryChannelTitle, style: TradeStyle.bold(14, color: AppColors.white)),
                const SizedBox(height: 4),
                Text(
                  l10n.industryChannelBody,
                  style: TradeStyle.medium(11.5, color: AppColors.white.withValues(alpha: 0.85)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const SizedBox(
            width: 52,
            height: 30,
            child: Stack(
              children: [
                PositionedDirectional(end: 0, child: _Flag(Country.saudi)),
                PositionedDirectional(start: 0, child: _Flag(Country.kuwait)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Flag extends StatelessWidget {
  const _Flag(this.country);

  final Country country;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2),
      ),
      child: Text(country.flag, style: const TextStyle(fontSize: 17)),
    );
  }
}
