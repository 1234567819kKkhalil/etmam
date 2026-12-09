import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// DL01-5 / DL02C · صورة المشروع 230 بطبقة بنفسجية (45% ← 70%)، زر الرجوع، والعنوان 20 تحت.
class DealHero extends StatelessWidget {
  const DealHero({required this.listing, super.key});

  /// null = لسا بيحمّل.
  final DealListingInfo? listing;

  @override
  Widget build(BuildContext context) {
    final listing = this.listing;
    final top = MediaQuery.paddingOf(context).top;
    return SizedBox(
      height: 230 - 44 + top,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (listing == null) const EtmamSkeleton(radius: 0) else EtmamImage(listing.imageUrl),
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.primaryDeep.withValues(alpha: 0.45), AppColors.primaryDeep.withValues(alpha: 0.7)],
              ),
            ),
          ),
          PositionedDirectional(
            start: 16,
            top: top + 8,
            child: _GlassButton(label: MaterialLocalizations.of(context).backButtonTooltip, onTap: () => context.pop()),
          ),
          if (listing != null)
            PositionedDirectional(
              start: 20,
              end: 20,
              bottom: 22,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.h2.copyWith(fontSize: 20, color: AppColors.white, height: 1.3),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    [
                      listing.categoryLabel,
                      '#${listing.number}',
                      if (listing.location.isNotEmpty) listing.location,
                    ].where((part) => part.isNotEmpty).join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption.copyWith(
                      fontSize: 12.5,
                      color: AppColors.white.withValues(alpha: 0.85),
                      height: 1.2,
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

class _GlassButton extends StatelessWidget {
  const _GlassButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.2),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: const SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(AppIcons.arrowBack, size: 20, color: AppColors.white)),
          ),
        ),
      ),
    );
  }
}

/// كرت التفاصيل: أبيض بزوايا 22، حشوة 16، ومسافة 14 بين الأجزاء.
class DealSectionCard extends StatelessWidget {
  const DealSectionCard({required this.children, super.key, this.title, this.trailing});

  final String? title;
  final Widget? trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final title = this.title;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.title.copyWith(fontSize: 16, color: AppColors.ink, height: 1.2),
                  ),
                ),
                ?trailing,
              ],
            ),
          for (final (index, child) in children.indexed) ...[
            if (index > 0 || title != null) const SizedBox(height: 14),
            child,
          ],
        ],
      ),
    );
  }
}

/// مربعات الأرقام الكبيرة (حشوة 10، زوايا 14، القيمة 16 ExtraBold).
class DealBigNums extends StatelessWidget {
  const DealBigNums({required this.items, super.key});

  /// (التسمية، القيمة، بنفسجي؟)
  final List<(String, String, bool)> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (index, (label, value, highlight)) in items.indexed) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: highlight ? AppColors.lavender : AppColors.surfaceSoft,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Text(
                    label,
                    maxLines: 1,
                    style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.2),
                  ),
                  const SizedBox(height: 4),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      value,
                      maxLines: 1,
                      style: AppTextStyles.title.copyWith(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: highlight ? AppColors.primary : AppColors.ink,
                        height: 1.2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// دائرة الحرف الأول (40) بلون ثابت لكل مزايد.
class BidderAvatar extends StatelessWidget {
  const BidderAvatar({required this.name, super.key, this.size = 40});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ink = BidderTint.ink(name);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: ink.withValues(alpha: 0.12), shape: BoxShape.circle),
      child: Text(
        BidderTint.initial(name),
        style: AppTextStyles.title.copyWith(fontSize: size * 0.4, color: ink, height: 1),
      ),
    );
  }
}

/// صف سوم (DL02C): الحرف، الاسم 14 والوقت 12، المبلغ 15 ExtraBold، وزر شات 32.
/// [top]: الأعلى بخلفية بنفسجية فاتحة وشيب «الأعلى».
class BidRow extends StatelessWidget {
  const BidRow({required this.bid, required this.country, super.key, this.top = false, this.onChat});

  final DealBid bid;
  final Country country;
  final bool top;
  final VoidCallback? onChat;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final name = bid.isMine ? l10n.youAt(DealsLabels.bidTime(l10n, bid.placedAt)) : bid.bidderName;
    final onChat = this.onChat;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: top ? const EdgeInsets.all(10) : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: top ? AppColors.lavender : AppColors.white.withValues(alpha: 0),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          BidderAvatar(name: bid.bidderName),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodyMd.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                          height: 1.2,
                        ),
                      ),
                    ),
                    if (top) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(999)),
                        child: Text(
                          l10n.topBadge,
                          style: AppTextStyles.tiny.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (!bid.isMine) ...[
                  const SizedBox(height: 3),
                  Text(
                    DealsLabels.bidTime(l10n, bid.placedAt),
                    style: AppTextStyles.caption.copyWith(color: AppColors.textMuted, height: 1.2),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            CurrencyFormatter.format(bid.amount, country),
            style: AppTextStyles.title.copyWith(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: top ? AppColors.primary : AppColors.ink,
              height: 1.2,
            ),
          ),
          if (onChat != null) ...[
            const SizedBox(width: 8),
            Semantics(
              button: true,
              label: l10n.chatWithName(bid.bidderName),
              child: Material(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: onChat,
                  borderRadius: BorderRadius.circular(16),
                  child: const SizedBox.square(
                    dimension: 32,
                    child: Center(child: AppIcon(AppIcons.chat, size: 16, color: AppColors.primary)),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// ملاحظة برتقالية 8% بنص #99401A 13 ودرع.
class DealNote extends StatelessWidget {
  const DealNote(this.text, {super.key, this.icon = AppIcons.shield});

  final String text;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.secondary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppIcon(icon, size: 16, color: AppColors.noteInk),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.bodySm.copyWith(fontSize: 13, color: AppColors.noteInk, height: 1.6),
            ),
          ),
        ],
      ),
    );
  }
}

/// تحميل صفحة التفاصيل (تحت الصورة).
class DealDetailsSkeleton extends StatelessWidget {
  const DealDetailsSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          EtmamSkeleton(height: 190, radius: 22),
          SizedBox(height: 14),
          EtmamSkeleton(height: 260, radius: 22),
        ],
      ),
    );
  }
}
