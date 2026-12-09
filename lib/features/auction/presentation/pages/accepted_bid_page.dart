import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_confirm_sheet.dart';
import 'package:etmam/core/widgets/etmam_fade_up_in.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/deals_actions.dart';
import 'package:etmam/features/auction/presentation/widgets/deal_details_widgets.dart';
import 'package:etmam/features/auction/presentation/widgets/deals_widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// DL02C-2 · «مبروك! قبلت السوم»: المشتري، المشروع، المبلغ، والتواصل.
class AcceptedBidPage extends StatelessWidget {
  const AcceptedBidPage({required this.accepted, super.key});

  final AcceptedBid accepted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bid = accepted.bid;
    final listing = accepted.listing;
    return Scaffold(
      backgroundColor: AppColors.scaffold,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
          children: [
            EtmamFadeUpIn(
              child: Center(
                child: Container(
                  width: 112,
                  height: 112,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: AppColors.bubbleGradient,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.3),
                        blurRadius: 30,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: const AppIcon(AppIcons.handshake, size: 48, color: AppColors.white),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              l10n.acceptedTitle,
              textAlign: TextAlign.center,
              style: AppTextStyles.h2.copyWith(fontSize: 22, color: AppColors.ink, height: 1.3),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.acceptedBody(bid.bidderName),
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, color: AppColors.textMuted, height: 1.6),
            ),
            const SizedBox(height: 22),
            EtmamFadeUpIn(
              delay: const Duration(milliseconds: 80),
              child: DealSectionCard(
                children: [
                  Row(
                    children: [
                      BidderAvatar(name: bid.bidderName, size: 48),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              bid.bidderName,
                              style: AppTextStyles.title.copyWith(fontSize: 16, color: AppColors.ink, height: 1.2),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const AppIcon(AppIcons.verified, size: 14, color: AppColors.verifiedBadge),
                                const SizedBox(width: 4),
                                Text(
                                  l10n.buyerVerified,
                                  style: AppTextStyles.caption.copyWith(color: AppColors.verifiedBadge, height: 1.2),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 1, color: AppColors.divider),
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: SizedBox.square(dimension: 48, child: EtmamImage(listing.imageUrl)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.projectLabel,
                              style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              listing.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  DealBigNums(
                    items: [
                      (l10n.acceptedBidLabel, CurrencyFormatter.format(bid.amount, listing.country), true),
                      (l10n.adNumberLabel, '#${listing.number}', false),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EtmamArrowPill(
                label: l10n.chatWithName(bid.bidderName),
                onTap: () => DealsActions.chat(context, bid.bidderId),
              ),
              const SizedBox(height: 10),
              DealButton(
                label: l10n.backToRequests,
                style: DealButtonStyle.outline,
                pill: false,
                onTap: () => context.pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
