import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:etmam/core/widgets/etmam_skeleton.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/presentation/cubit/deals_cubits.dart';
import 'package:etmam/features/auction/presentation/deals_ui.dart';
import 'package:flutter/material.dart';

/// DL01 · الهيدر البنفسجي (190 مع الستاتس بار) والأرقام الثلاثة طالعة فوق حافته بـ 26.
class DealsHeader extends StatelessWidget {
  const DealsHeader({required this.summary, required this.subtitle, super.key});

  final DealsSummary? summary;
  final String subtitle;

  static const LinearGradient _gradient = LinearGradient(
    begin: Alignment(-0.37, -1),
    end: Alignment(0.37, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.14, 0.86],
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final top = MediaQuery.paddingOf(context).top;
    final summary = this.summary;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Padding(
          // الأرقام 66 طول، 26 منها فوق الهيدر
          padding: const EdgeInsets.only(bottom: 40),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
            child: Container(
              height: 190 - 44 + top,
              width: double.infinity,
              decoration: const BoxDecoration(gradient: _gradient),
              child: Stack(
                children: [
                  _circle(left: 240, top: -90, size: 220, alpha: 0.10),
                  _circle(left: -40, top: 90 - 44 + top, size: 120, alpha: 0.08),
                  PositionedDirectional(
                    start: 20,
                    end: 20,
                    top: top + 52,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.myDeals,
                          style: AppTextStyles.h2.copyWith(fontSize: 20, color: AppColors.white, height: 1.2),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: AppTextStyles.labelMd.copyWith(
                            color: AppColors.white.withValues(alpha: 0.8),
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        PositionedDirectional(
          start: 16,
          end: 16,
          bottom: 0,
          child: Row(
            children: [
              for (final (index, (value, label, color)) in [
                (summary?.myBids, l10n.statMyBids, AppColors.primary),
                (summary?.receivedBids, l10n.statReceived, AppColors.secondary),
                (summary?.myAds, l10n.statMyAds, AppColors.verifiedBadge),
              ].indexed) ...[
                if (index > 0) const SizedBox(width: 8),
                Expanded(child: _Stat(value: value, label: label, color: color)),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _circle({required double left, required double top, required double size, required double alpha}) {
    return Positioned(
      left: left,
      top: top,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withValues(alpha: alpha)),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label, required this.color});

  final int? value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 16, offset: Offset(0, 6))],
      ),
      child: Column(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              value == null ? '–' : '$value',
              key: ValueKey(value),
              style: AppTextStyles.h2.copyWith(fontSize: 18, fontWeight: FontWeight.w800, color: color, height: 1.2),
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.tinyMedium.copyWith(fontSize: 11.5, color: AppColors.textMuted, height: 1.2)),
        ],
      ),
    );
  }
}

/// التابات: أبيض بزوايا 14 وحشوة 4، والمختار بالتدرّج (13 بولد أبيض).
class DealsTabs extends StatelessWidget {
  const DealsTabs({required this.selected, required this.onSelect, super.key, this.businessLabel});

  final DealsTab selected;
  final ValueChanged<DealsTab> onSelect;

  /// الحسابات التجارية: تاب أول «إعلانات الوكالة» (DL00). null = بدونه.
  final String? businessLabel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          for (final (index, (tab, label)) in [
            if (businessLabel case final business?) (DealsTab.business, business),
            (DealsTab.myBids, l10n.statMyBids),
            (DealsTab.received, l10n.tabReceived),
            (DealsTab.myAds, l10n.statMyAds),
          ].indexed) ...[
            if (index > 0) const SizedBox(width: 4),
            Expanded(
              child: Semantics(
                button: true,
                selected: tab == selected,
                child: GestureDetector(
                  onTap: () => onSelect(tab),
                  behavior: HitTestBehavior.opaque,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: tab == selected ? AppColors.bubbleGradient : null,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      label,
                      maxLines: 1,
                      style: AppTextStyles.labelMd.copyWith(
                        height: 1.2,
                        fontWeight: tab == selected ? FontWeight.w700 : FontWeight.w500,
                        color: tab == selected ? AppColors.white : AppColors.textMuted,
                      ),
                    ),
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

/// فلتر صغير (12×6، زوايا 16): المختار بنفسجي 10% ونص بولد، والباقي أبيض بحدود #EDE8F5.
class DealsFilterChip extends StatelessWidget {
  const DealsFilterChip({required this.label, required this.selected, required this.onTap, super.key});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary.withValues(alpha: 0.1) : AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: selected ? AppColors.white.withValues(alpha: 0) : AppColors.divider),
          ),
          child: Text(
            label,
            style: AppTextStyles.caption.copyWith(
              height: 1.2,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.primary : AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

/// «شغّالة (4) / منتهية (2)».
class DealsPhaseChips extends StatelessWidget {
  const DealsPhaseChips({
    required this.phase,
    required this.liveCount,
    required this.endedCount,
    required this.onSelect,
    super.key,
  });

  final DealsPhase phase;
  final int liveCount;
  final int endedCount;
  final ValueChanged<DealsPhase> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        DealsFilterChip(
          label: l10n.phaseLive(liveCount),
          selected: phase == DealsPhase.live,
          onTap: () => onSelect(DealsPhase.live),
        ),
        DealsFilterChip(
          label: l10n.phaseEnded(endedCount),
          selected: phase == DealsPhase.ended,
          onTap: () => onSelect(DealsPhase.ended),
        ),
      ],
    );
  }
}

/// كرت بـ«صفقاتي»: أبيض بزوايا 20 وحدود خفيفة، حشوة 14، وأعلى الكرت مفصول بخط عن الأرقام والأزرار
/// (كل جزء واضح لحاله بدل ما يكونوا داخلين ببعض).
class DealCard extends StatelessWidget {
  const DealCard({required this.children, super.key, this.onTap});

  final List<Widget> children;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderFaint),
        boxShadow: const [BoxShadow(color: AppColors.softShadow, blurRadius: 18, offset: Offset(0, 8))],
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (index, child) in children.indexed) ...[
                  if (index == 1)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1, thickness: 1, color: AppColors.borderFaint),
                    )
                  else if (index > 1)
                    const SizedBox(height: 12),
                  child,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// أعلى الكرت: الصورة 64 (زوايا 14)، العنوان 14.5 (سطرين) والوقت تحته بكبسولة، والشيب بالنهاية.
class DealCardTop extends StatelessWidget {
  const DealCardTop({
    required this.title,
    required this.imageUrl,
    required this.time,
    super.key,
    this.urgent = false,
    this.chip,
  });

  final String title;
  final String? imageUrl;
  final String time;

  /// العدّاد الأحمر (أقل من 6 ساعات).
  final bool urgent;
  final DealChip? chip;

  @override
  Widget build(BuildContext context) {
    final chip = this.chip;
    final timeColor = urgent ? AppColors.expired : AppColors.textMuted;
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox.square(dimension: 64, child: EtmamImage(imageUrl)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyMd.copyWith(
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: urgent ? AppColors.expired.withValues(alpha: 0.08) : AppColors.surfaceSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppIcon(AppIcons.clock, size: 12, color: timeColor),
                    const SizedBox(width: 4),
                    Flexible(
                      child: Text(
                        time,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.tiny.copyWith(fontWeight: FontWeight.w700, color: timeColor, height: 1.2),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (chip != null) ...[
          const SizedBox(width: 12),
          DealStatusChip(chip: chip),
        ],
      ],
    );
  }
}

class DealStatusChip extends StatelessWidget {
  const DealStatusChip({required this.chip, super.key, this.fontSize = 11.5});

  final DealChip chip;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: chip.background, borderRadius: BorderRadius.circular(999)),
      child: Text(
        chip.label,
        style: AppTextStyles.tiny.copyWith(fontSize: fontSize, fontWeight: FontWeight.w700, color: chip.ink, height: 1.2),
      ),
    );
  }
}

/// مربع رقم (#F6F4FA، زوايا 14): التسمية 11 والقيمة 14 بولد.
class DealNumTile extends StatelessWidget {
  const DealNumTile({required this.label, required this.value, super.key, this.highlight = false});

  final String label;
  final String value;

  /// بنفسجي (سومك، أعلى سوم بالطلبات).
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textMuted, height: 1.2),
          ),
          const SizedBox(height: 5),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              maxLines: 1,
              style: AppTextStyles.bodyMd.copyWith(
                fontWeight: FontWeight.w700,
                color: highlight ? AppColors.primary : AppColors.ink,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// صف مربعات أرقام بمسافة 10.
class DealNums extends StatelessWidget {
  const DealNums({required this.tiles, super.key});

  final List<DealNumTile> tiles;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final (index, tile) in tiles.indexed) ...[
          if (index > 0) const SizedBox(width: 10),
          Expanded(child: tile),
        ],
      ],
    );
  }
}

/// شكل أزرار الكروت.
enum DealButtonStyle {
  /// برتقالي كبسولة («زد سومك»).
  orange,

  /// متدرّج كبسولة («شوف السومات»، «تواصل مع البائع»).
  gradient,

  /// أبيض بحدود بنفسجية 45% («تفاصيل السوم»).
  outline,
}

class DealButton extends StatelessWidget {
  const DealButton({
    required this.label,
    required this.onTap,
    required this.style,
    super.key,
    this.icon,
    this.pill = true,
  });

  final String label;
  final VoidCallback? onTap;
  final DealButtonStyle style;
  final String? icon;

  /// كبسولة كاملة، وإلا زوايا 12.
  final bool pill;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(pill ? 999 : 12);
    final outline = style == DealButtonStyle.outline;
    final ink = outline ? AppColors.primary : AppColors.white;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: switch (style) {
          DealButtonStyle.orange => AppColors.secondary,
          DealButtonStyle.outline => AppColors.white,
          DealButtonStyle.gradient => null,
        },
        gradient: style == DealButtonStyle.gradient ? AppColors.bubbleGradient : null,
        borderRadius: radius,
        border: outline ? Border.all(color: AppColors.primary.withValues(alpha: 0.45), width: 1.5) : null,
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: radius,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (icon case final icon?) ...[
                  AppIcon(icon, size: 15, color: ink),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodyMd.copyWith(
                      fontSize: outline ? 14 : 13.5,
                      fontWeight: FontWeight.w700,
                      color: ink,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// الحالة الفاضية والخطأ بتابات «صفقاتي».
class DealsMessage extends StatelessWidget {
  const DealsMessage({
    required this.icon,
    required this.title,
    super.key,
    this.body,
    this.action,
    this.onAction,
    this.actionIcon,
  });

  final String icon;
  final String title;
  final String? body;
  final String? action;
  final VoidCallback? onAction;
  final String? actionIcon;

  @override
  Widget build(BuildContext context) {
    final action = this.action;
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 32, 32, 0),
      child: Column(
        children: [
          Container(
            width: 112,
            height: 112,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
            child: AppIcon(icon, size: 40, color: AppColors.primary),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.h3.copyWith(fontSize: 18, color: AppColors.ink, height: 1.2),
          ),
          if (body != null) ...[
            const SizedBox(height: 10),
            Text(
              body!,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySm.copyWith(fontSize: 13.5, height: 22 / 13.5, color: AppColors.textMuted),
            ),
          ],
          if (action != null) ...[
            const SizedBox(height: 18),
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(999),
                boxShadow: [
                  BoxShadow(color: AppColors.secondary.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 6)),
                ],
              ),
              child: Material(
                type: MaterialType.transparency,
                child: InkWell(
                  onTap: onAction,
                  borderRadius: BorderRadius.circular(999),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (actionIcon case final icon?) ...[
                          AppIcon(icon, size: 18, color: AppColors.white),
                          const SizedBox(width: 8),
                        ],
                        Text(
                          action,
                          style: AppTextStyles.title.copyWith(fontSize: 15, color: AppColors.white, height: 1.2),
                        ),
                      ],
                    ),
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

class DealCardSkeleton extends StatelessWidget {
  const DealCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const DealCard(
      children: [
        Row(
          children: [
            EtmamSkeleton(width: 64, height: 64),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EtmamSkeleton(width: 150, height: 14, radius: 7),
                  SizedBox(height: 8),
                  EtmamSkeleton(width: 90, height: 12, radius: 6),
                ],
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(child: EtmamSkeleton(height: 54)),
            SizedBox(width: 10),
            Expanded(child: EtmamSkeleton(height: 54)),
          ],
        ),
        EtmamSkeleton(height: 42, radius: 21),
      ],
    );
  }
}
