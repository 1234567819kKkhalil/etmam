import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/time_ago.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/presentation/seller_ui.dart';
import 'package:etmam/features/profile/presentation/widgets/seller_common.dart';
import 'package:flutter/material.dart';

/// الصورة (108 مع صح التوثيق)، الاسم، «الدولة · المدينة» و«عضو منذ»، وشيب التقييم.
class SellerIdentity extends StatelessWidget {
  const SellerIdentity({required this.profile, super.key});

  final SellerProfile profile;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      children: [
        SizedBox.square(
          dimension: 108,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SellerAvatar(
                url: profile.avatarUrl,
                size: 108,
                border: Border.all(color: AppColors.white, width: 4),
              ),
              if (profile.verified)
                PositionedDirectional(
                  end: 6,
                  top: 78,
                  child: Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.verifiedBadge,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.white, width: 3),
                    ),
                    child: const AppIcon(AppIcons.check, size: 16, color: AppColors.white),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(profile.name, style: AppTextStyles.h1.copyWith(fontSize: 24, color: AppColors.ink, height: 1.2)),
        const SizedBox(height: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(profile.country.flag, style: const TextStyle(fontSize: 12)),
            const SizedBox(width: 6),
            Text(
              l10n.sellerLocation(profile.country.nameAr, profile.city),
              style: SellerText.muted.copyWith(fontSize: 12.5),
            ),
            const SizedBox(width: 14),
            const AppIcon(AppIcons.clock, size: 14, color: AppColors.textMuted),
            const SizedBox(width: 4),
            Text(l10n.memberSince('${profile.memberSince}'), style: SellerText.muted.copyWith(fontSize: 12.5)),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(color: AppColors.ratingSoft, borderRadius: BorderRadius.circular(999)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const AppIcon(AppIcons.starFilled, size: 15, color: AppColors.star),
              const SizedBox(width: 6),
              Text(
                profile.rating.average.toStringAsFixed(1),
                style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
              ),
              const SizedBox(width: 6),
              Text(l10n.ratingsCountParen(profile.rating.count), style: SellerText.muted),
            ],
          ),
        ),
      ],
    );
  }
}

/// كرت الأرقام: «إعلان نشط · صفقة تمت · تقبيل» مع فواصل.
class SellerStatsCard extends StatelessWidget {
  const SellerStatsCard({required this.stats, super.key});

  final SellerStats stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final items = [
      (stats.activeListings, l10n.statActiveListings),
      (stats.completedDeals, l10n.statCompletedDeals),
      (stats.handovers, l10n.statHandovers),
    ];
    return SellerPanel(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
      child: Row(
        children: [
          for (final (index, (value, label)) in items.indexed) ...[
            if (index > 0) Container(width: 1, height: 36, color: AppColors.divider),
            Expanded(
              child: Column(
                children: [
                  Text(
                    '$value',
                    style: AppTextStyles.h1.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.primary,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(label, style: SellerText.muted),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// «تواصل بالشات» (بيعبّي العرض)، دائرة الواتساب الخضرا، ودائرة الاتصال البيضا.
class SellerContactActions extends StatelessWidget {
  const SellerContactActions({required this.onChat, required this.onWhatsApp, required this.onCall, super.key});

  final VoidCallback onChat;
  final VoidCallback onWhatsApp;
  final VoidCallback onCall;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Material(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(999),
            child: InkWell(
              onTap: onChat,
              borderRadius: BorderRadius.circular(999),
              child: SizedBox(
                height: 50,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const AppIcon(AppIcons.chat, size: 20, color: AppColors.white),
                    const SizedBox(width: 8),
                    Text(
                      l10n.chatWithSellerAction,
                      style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        _RoundAction(
          color: AppColors.whatsapp,
          icon: AppIcons.whatsapp,
          iconSize: 24,
          iconColor: AppColors.white,
          tooltip: l10n.shareWhatsApp,
          onTap: onWhatsApp,
        ),
        const SizedBox(width: 10),
        _RoundAction(
          color: AppColors.white,
          icon: AppIcons.phone,
          iconSize: 22,
          iconColor: AppColors.primary,
          tooltip: l10n.callSellerTitle,
          onTap: onCall,
          shadow: true,
        ),
      ],
    );
  }
}

class _RoundAction extends StatelessWidget {
  const _RoundAction({
    required this.color,
    required this.icon,
    required this.iconSize,
    required this.iconColor,
    required this.tooltip,
    required this.onTap,
    this.shadow = false,
  });

  final Color color;
  final String icon;
  final double iconSize;
  final Color iconColor;
  final String tooltip;
  final VoidCallback onTap;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: DecoratedBox(
        decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: shadow ? SellerPanel.shadow : null),
        child: Material(
          color: color,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox.square(
              dimension: 52,
              child: Center(
                child: AppIcon(icon, size: iconSize, color: iconColor),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// شارات الثقة: هوية المعلن، سرعة الرد، معدل الرد.
class SellerTrustBadges extends StatelessWidget {
  const SellerTrustBadges({required this.trust, super.key});

  final SellerTrust trust;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final badges = [
      (
        icon: AppIcons.shield,
        tint: AppColors.lilac,
        iconColor: AppColors.primaryVivid,
        value: trust.identityVerified ? l10n.identityVerified : l10n.identityNotVerified,
        label: l10n.trustIdentity,
      ),
      (
        icon: AppIcons.clock,
        tint: AppColors.secondarySoft,
        iconColor: AppColors.secondary,
        value: trust.responseLabel(l10n),
        label: l10n.trustResponseTime,
      ),
      (
        icon: AppIcons.chat,
        tint: AppColors.lavender,
        iconColor: AppColors.primary,
        value: '${trust.responseRate}%',
        label: l10n.trustResponseRate,
      ),
    ];
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, badge) in badges.indexed) ...[
          if (index > 0) const SizedBox(width: 10),
          Expanded(
            child: SellerPanel(
              radius: 20,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: badge.tint, borderRadius: BorderRadius.circular(14)),
                    child: AppIcon(badge.icon, size: 20, color: badge.iconColor),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    badge.value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink),
                  ),
                  const SizedBox(height: 6),
                  Text(badge.label, style: SellerText.mutedSmall),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// «نبذة عن البائع».
class SellerBioCard extends StatelessWidget {
  const SellerBioCard({required this.bio, super.key});

  final String bio;

  @override
  Widget build(BuildContext context) {
    return SellerPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(context.l10n.aboutSeller, style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.ink)),
          const SizedBox(height: 8),
          Text(
            bio,
            style: AppTextStyles.bodySm.copyWith(color: AppColors.textMuted, height: 22 / 13),
          ),
        ],
      ),
    );
  }
}

/// تابات البروفايل: الإعلانات · تم البيع · التقييمات (خط 56×3 تحت المختار).
enum SellerTab { listings, sold, reviews }

class SellerTabs extends StatelessWidget {
  const SellerTabs({required this.selected, required this.counts, required this.onSelect, super.key});

  final SellerTab selected;
  final SellerListingCounts counts;
  final ValueChanged<SellerTab> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String label(SellerTab tab) => switch (tab) {
      SellerTab.listings => l10n.sellerTabListings(counts.all),
      SellerTab.sold => l10n.sellerTabSold(counts.sold),
      SellerTab.reviews => l10n.sellerTabReviews,
    };

    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.divider)),
      ),
      child: Row(
        children: [
          for (final tab in SellerTab.values)
            Expanded(
              child: Semantics(
                button: true,
                selected: tab == selected,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onSelect(tab),
                  child: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Column(
                      children: [
                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 180),
                          style: AppTextStyles.bodyMd.copyWith(
                            fontWeight: tab == selected ? FontWeight.w700 : FontWeight.w500,
                            color: tab == selected ? AppColors.primary : AppColors.textMuted,
                          ),
                          child: Text(label(tab)),
                        ),
                        const SizedBox(height: 8),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                          width: 56,
                          height: 3,
                          decoration: BoxDecoration(
                            color: tab == selected ? AppColors.primary : Colors.transparent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// ملخص التقييم: المعدل الكبير والنجوم والعدد، وأشرطة كل نجمة.
class SellerRatingSummary extends StatelessWidget {
  const SellerRatingSummary({required this.rating, super.key});

  final SellerRating rating;

  @override
  Widget build(BuildContext context) {
    return SellerPanel(
      child: Row(
        children: [
          Column(
            children: [
              Text(
                rating.average.toStringAsFixed(1),
                style: AppTextStyles.display.copyWith(fontSize: 38, fontWeight: FontWeight.w800, color: AppColors.ink),
              ),
              const SizedBox(height: 2),
              StarsRow(value: rating.average, size: 13),
              const SizedBox(height: 2),
              Text(context.l10n.ratingsCount(rating.count), style: SellerText.mutedSmall),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: [
                for (var stars = 5; stars >= 1; stars--) ...[
                  if (stars < 5) const SizedBox(height: 6),
                  _Bar(stars: stars, share: rating.share(stars)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({required this.stars, required this.share});

  final int stars;
  final double share;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 14,
      child: Row(
        children: [
          SizedBox(
            width: 8,
            child: Text(
              '$stars',
              textAlign: TextAlign.center,
              style: SellerText.muted.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: Container(
                height: 6,
                color: AppColors.divider,
                alignment: AlignmentDirectional.centerStart,
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: share),
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => FractionallySizedBox(
                    widthFactor: value,
                    heightFactor: 1,
                    child: const DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColors.star,
                        borderRadius: BorderRadius.all(Radius.circular(3)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// كرت تقييم: صاحب التقييم ووقته، النجوم، والتعليق.
class SellerReviewCard extends StatelessWidget {
  const SellerReviewCard({required this.review, super.key});

  final SellerReview review;

  @override
  Widget build(BuildContext context) {
    return SellerPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SellerAvatar(url: review.authorAvatarUrl, size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      review.authorName,
                      style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.ink),
                    ),
                    const SizedBox(height: 2),
                    Text(TimeAgo.format(review.createdAt), style: SellerText.mutedSmall),
                  ],
                ),
              ),
              StarsRow(value: review.stars),
            ],
          ),
          if (review.comment.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              review.comment,
              style: AppTextStyles.bodySm.copyWith(color: AppColors.ink, height: 21 / 13),
            ),
          ],
        ],
      ),
    );
  }
}

/// «الإبلاغ عن البائع» تحت البروفايل.
class ReportSellerTile extends StatelessWidget {
  const ReportSellerTile({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.borderInput),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: const BoxDecoration(color: AppColors.expiredSoft, shape: BoxShape.circle),
                child: const AppIcon(AppIcons.flag, size: 18, color: AppColors.expired),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.reportSeller,
                      style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.expired),
                    ),
                    const SizedBox(height: 2),
                    Text(l10n.reportSellerHint, style: SellerText.mutedSmall),
                  ],
                ),
              ),
              const AppIcon(AppIcons.arrowNext, size: 16, color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}
