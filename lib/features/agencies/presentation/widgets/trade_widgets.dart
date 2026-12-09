import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/core/widgets/etmam_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// ستايل الوكالات والتوزيع والصناعات (فيجما VD01 / SI01): التدرّج والظلال.
abstract final class TradeStyle {
  /// تدرّج الأزرار والتبويب المختار والشارات (#7833C7 ← #4B0F8C).
  static const LinearGradient gradient = LinearGradient(
    begin: Alignment(-0.45, -1),
    end: Alignment(0.45, 1),
    colors: [AppColors.primaryGradientStart, AppColors.primary],
    stops: [0.143, 0.857],
  );

  /// ظل الكروت بالقائمة (0 10 24، بنفسجي 8%).
  static final List<BoxShadow> cardShadow = [
    BoxShadow(color: AppColors.primary.withValues(alpha: 0.08), blurRadius: 24, offset: const Offset(0, 10)),
  ];

  /// ظل التبويبات وكروت التفاصيل (0 6 9، بنفسجي 6%).
  static final List<BoxShadow> softShadow = [
    BoxShadow(color: AppColors.primary.withValues(alpha: 0.06), blurRadius: 9, offset: const Offset(0, 6)),
  ];

  /// ظل الصورة على الكرت (شفاف لنص الصورة وبعدين غامق).
  static final LinearGradient mediaShade = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: const [0.45, 1],
    colors: [AppColors.ink.withValues(alpha: 0), AppColors.ink.withValues(alpha: 0.6)],
  );

  static TextStyle bold(double size, {Color color = AppColors.ink}) =>
      AppTextStyles.bodySm.copyWith(fontSize: size, fontWeight: FontWeight.w700, color: color, height: 1.2);

  static TextStyle medium(double size, {Color color = AppColors.textMuted}) =>
      AppTextStyles.bodySm.copyWith(fontSize: size, fontWeight: FontWeight.w500, color: color, height: 1.2);
}

/// الهيدر البنفسجي (150 بفيجما): دايرتين شفافات، رجوع، العنوان والوصف.
class TradeHeader extends StatelessWidget {
  const TradeHeader({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(bottom: Radius.circular(28)),
      child: Container(
        height: 150 - 44 + top,
        decoration: const BoxDecoration(gradient: TradeStyle.gradient),
        child: Stack(
          children: [
            const _Bubble(left: 250, top: -100, size: 220, alpha: 0.10),
            _Bubble(left: -40, top: 126 - 44 + top, size: 120, alpha: 0.08),
            PositionedDirectional(
              start: 16,
              end: 16,
              top: top + 8,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const TradeCircleButton(),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TradeStyle.bold(17, color: AppColors.white),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TradeStyle.medium(12.5, color: AppColors.white.withValues(alpha: 0.8)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({required this.left, required this.top, required this.size, required this.alpha});

  final double left;
  final double top;
  final double size;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: alpha),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// زر دائري شفاف (رجوع بالهيدر، رجوع وحفظ فوق الصورة).
class TradeCircleButton extends StatelessWidget {
  const TradeCircleButton({super.key, this.icon = AppIcons.arrowBack, this.onTap, this.tooltip, this.alpha = 0.18});

  final String icon;

  /// null = رجوع.
  final VoidCallback? onTap;
  final String? tooltip;
  final double alpha;

  @override
  Widget build(BuildContext context) {
    final isBack = icon == AppIcons.arrowBack;
    return Semantics(
      button: true,
      label: tooltip ?? (isBack ? MaterialLocalizations.of(context).backButtonTooltip : null),
      child: Material(
        color: AppColors.white.withValues(alpha: alpha),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap ?? () => Navigator.of(context).maybePop(),
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 40,
            child: Center(child: AppIcon(icon, size: 18, color: AppColors.white)),
          ),
        ),
      ),
    );
  }
}

/// التبويبات بكرت أبيض (r18): المختار بالتدرّج البنفسجي.
class TradeTabs<T> extends StatelessWidget {
  const TradeTabs({required this.tabs, required this.selected, required this.onChanged, super.key});

  final Map<T, String> tabs;
  final T selected;
  final ValueChanged<T> onChanged;

  static const Duration _duration = Duration(milliseconds: 260);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: TradeStyle.softShadow,
      ),
      child: Row(
        children: [
          for (final (index, entry) in tabs.entries.indexed) ...[
            if (index > 0) const SizedBox(width: 4),
            Expanded(
              child: Semantics(
                button: true,
                selected: entry.key == selected,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (entry.key == selected) return;
                    unawaited(HapticFeedback.selectionClick());
                    onChanged(entry.key);
                  },
                  child: AnimatedContainer(
                    duration: _duration,
                    curve: Curves.easeOutCubic,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      gradient: entry.key == selected ? TradeStyle.gradient : null,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: _duration,
                      style: TradeStyle.bold(13, color: entry.key == selected ? AppColors.white : AppColors.textMuted),
                      child: Text(entry.value, maxLines: 1, overflow: TextOverflow.ellipsis),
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

/// حقل البحث الأبيض (48) وزر الفلتر البنفسجي (عليه نقطة برتقالية إذا الفلتر شغّال).
class TradeSearchRow extends StatelessWidget {
  const TradeSearchRow({
    required this.controller,
    required this.hint,
    required this.onChanged,
    required this.onFilterTap,
    super.key,
    this.filterActive = false,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback onFilterTap;
  final bool filterActive;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final style = AppTextStyles.bodySm.copyWith(height: 1.2);

    return SizedBox(
      height: 48,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsetsDirectional.only(start: 15, end: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.borderFaint),
              ),
              child: Row(
                children: [
                  const AppIcon(AppIcons.search, size: 22, color: AppColors.textMuted),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      textInputAction: TextInputAction.search,
                      style: style.copyWith(color: AppColors.ink),
                      decoration: InputDecoration(
                        hintText: hint,
                        hintStyle: style.copyWith(color: AppColors.textPlaceholder),
                        filled: false,
                        isCollapsed: true,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                  ListenableBuilder(
                    listenable: controller,
                    builder: (context, _) => AnimatedSwitcher(
                      duration: const Duration(milliseconds: 150),
                      child: controller.text.isEmpty
                          ? const SizedBox(width: 8)
                          : IconButton(
                              tooltip: l10n.clear,
                              visualDensity: VisualDensity.compact,
                              onPressed: () {
                                controller.clear();
                                onChanged('');
                              },
                              icon: const AppIcon(AppIcons.x, size: 14, color: AppColors.textMuted),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Semantics(
            button: true,
            label: l10n.filterTitle,
            child: Material(
              color: AppColors.primaryDeep,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: onFilterTap,
                borderRadius: BorderRadius.circular(14),
                child: SizedBox.square(
                  dimension: 48,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const AppIcon(AppIcons.sliders, size: 22, color: AppColors.white),
                      PositionedDirectional(
                        top: 9,
                        end: 9,
                        child: AnimatedScale(
                          scale: filterActive ? 1 : 0,
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOutBack,
                          child: Container(
                            width: 9,
                            height: 9,
                            decoration: BoxDecoration(
                              color: AppColors.secondary,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.primaryDeep, width: 1.5),
                            ),
                          ),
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

/// «24 وكالة متاحة» (الرقم برتقالي) و«الأحدث» على الطرف التاني.
class TradeResultsRow extends StatelessWidget {
  const TradeResultsRow({
    required this.count,
    required this.label,
    super.key,
    this.loading = false,
    this.accentLabel = false,
  });

  final int count;

  /// بعد الرقم («وكالة متاحة»).
  final String label;
  final bool loading;

  /// المصانع: السطر كله برتقالي («12 مصنع سعودي»).
  final bool accentLabel;

  @override
  Widget build(BuildContext context) {
    final style = TradeStyle.bold(13, color: accentLabel ? AppColors.secondary : AppColors.ink);
    return Row(
      children: [
        Expanded(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: loading
                ? const SizedBox(height: 16)
                : Text.rich(
                    key: ValueKey('$count-$label'),
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '$count ',
                          style: style.copyWith(color: AppColors.secondary),
                        ),
                        TextSpan(text: label),
                      ],
                    ),
                    style: style,
                  ),
          ),
        ),
        Text(context.l10n.sortNewest, style: TradeStyle.bold(12, color: AppColors.textMuted)),
        const SizedBox(width: 4),
        const AppIcon(AppIcons.chevronDown, size: 12, color: AppColors.textMuted),
      ],
    );
  }
}

/// كرت إعلان بالقائمة (r22): الصورة مع الشيبس فوقها، وتحتها [child].
class TradeListingCard extends StatelessWidget {
  const TradeListingCard({
    required this.image,
    required this.mediaHeight,
    required this.category,
    required this.saved,
    required this.onSave,
    required this.onOpen,
    required this.child,
    super.key,
    this.bottomStart,
    this.bottomEnd,
    this.bottomInset = 10,
  });

  final String? image;
  final double mediaHeight;

  /// شيب القسم الأبيض فوق (بداية السطر).
  final String category;
  final bool saved;
  final VoidCallback onSave;
  final VoidCallback onOpen;
  final Widget child;

  /// تحت على الصورة: البداية (الشارة) والنهاية (الموقع).
  final Widget? bottomStart;
  final Widget? bottomEnd;
  final double bottomInset;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: TradeStyle.cardShadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          GestureDetector(
            onTap: onOpen,
            child: SizedBox(
              height: mediaHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  EtmamImage(image),
                  IgnorePointer(
                    child: DecoratedBox(decoration: BoxDecoration(gradient: TradeStyle.mediaShade)),
                  ),
                  PositionedDirectional(top: 12, start: 12, child: TradeImageChip.light(category)),
                  PositionedDirectional(
                    top: 12,
                    end: 12,
                    child: TradeSaveButton(saved: saved, onTap: onSave),
                  ),
                  if (bottomStart case final start?)
                    PositionedDirectional(bottom: bottomInset, start: 12, child: start),
                  if (bottomEnd case final end?) PositionedDirectional(bottom: bottomInset, end: 12, child: end),
                ],
              ),
            ),
          ),
          Padding(padding: const EdgeInsets.all(14), child: child),
        ],
      ),
    );
  }
}

/// قلب الحفظ الأبيض (34) فوق صورة الكرت.
class TradeSaveButton extends StatelessWidget {
  const TradeSaveButton({required this.saved, required this.onTap, super.key});

  final bool saved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: saved,
      label: context.l10n.favorite,
      child: Material(
        color: AppColors.white.withValues(alpha: 0.92),
        shape: const CircleBorder(),
        child: InkWell(
          onTap: () {
            unawaited(HapticFeedback.lightImpact());
            onTap();
          },
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 34,
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
                child: AppIcon(
                  saved ? AppIcons.likeFilled : AppIcons.heart,
                  key: ValueKey(saved),
                  size: 16,
                  color: saved ? AppColors.secondary : AppColors.primary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// الشيبس فوق الصورة (r12، 11 بولد).
class TradeImageChip extends StatelessWidget {
  const TradeImageChip._({
    required this.label,
    required this.textColor,
    super.key,
    this.color,
    this.gradient,
    this.flag,
  });

  /// القسم: أبيض 92% ونص بنفسجي.
  factory TradeImageChip.light(String label, {Key? key}) => TradeImageChip._(
    key: key,
    label: label,
    color: AppColors.white.withValues(alpha: 0.92),
    textColor: AppColors.primary,
  );

  /// الموقع / «صنع في السعودية»: غامق شفاف مع العلم.
  factory TradeImageChip.dark(String label, {required Country flag, Key? key, double alpha = 0.4}) => TradeImageChip._(
    key: key,
    label: label,
    color: AppColors.ink.withValues(alpha: alpha),
    textColor: AppColors.white,
    flag: flag,
  );

  /// «حصرية» / «جديد» / «يورّد للكويت»: برتقالي.
  factory TradeImageChip.orange(String label, {Key? key, Country? flag}) =>
      TradeImageChip._(key: key, label: label, color: AppColors.secondary, textColor: AppColors.white, flag: flag);

  /// «غير حصرية» / «موثّق» / «جملة»: بالتدرّج.
  factory TradeImageChip.gradient(String label, {Key? key}) =>
      TradeImageChip._(key: key, label: label, gradient: TradeStyle.gradient, textColor: AppColors.white);

  final String label;
  final Color? color;
  final Gradient? gradient;
  final Color textColor;
  final Country? flag;

  @override
  Widget build(BuildContext context) {
    final flag = this.flag;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: flag == null ? 10 : 9, vertical: 5),
      decoration: BoxDecoration(color: color, gradient: gradient, borderRadius: BorderRadius.circular(12)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (flag != null) ...[CountryFlagBadge(country: flag, size: 15), const SizedBox(width: 4)],
          Text(label, style: TradeStyle.bold(11, color: textColor)),
        ],
      ),
    );
  }
}

/// مربع الشعار (44، بنفسجي فاتح) بأول الكرت.
class TradeLogoBox extends StatelessWidget {
  const TradeLogoBox({required this.icon, super.key});

  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: AppColors.lavender, borderRadius: BorderRadius.circular(14)),
      child: AppIcon(icon, size: 22, color: AppColors.primary),
    );
  }
}

/// دايرة التوثيق بالتدرّج مع صح أبيض.
class TradeVerifiedDot extends StatelessWidget {
  const TradeVerifiedDot({super.key, this.size = 14});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(gradient: TradeStyle.gradient, shape: BoxShape.circle),
      child: AppIcon(AppIcons.check, size: size * 9 / 14, color: AppColors.white),
    );
  }
}

/// شعار + اسم + سطر تحته (مع صح التوثيق إذا [verified]).
class TradeCardHead extends StatelessWidget {
  const TradeCardHead({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
    this.verified = false,
  });

  final String icon;
  final String title;
  final String subtitle;
  final bool verified;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        TradeLogoBox(icon: icon),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TradeStyle.bold(15)),
              const SizedBox(height: 3),
              Row(
                children: [
                  Flexible(
                    child: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis, style: TradeStyle.medium(12)),
                  ),
                  if (verified) ...[const SizedBox(width: 4), const TradeVerifiedDot()],
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// معلومة بالشريط الرمادي: القيمة بأيقونتها وتحتها التسمية.
typedef TradeStripItem = ({String icon, String value, String label});

/// الشريط الرمادي (r14) بمعلومات الكرت مفصولة بخطوط.
class TradeInfoStrip extends StatelessWidget {
  const TradeInfoStrip({required this.items, super.key});

  final List<TradeStripItem> items;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      decoration: BoxDecoration(color: AppColors.surfaceSoft, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          for (final (index, item) in items.indexed) ...[
            if (index > 0) Container(width: 1, height: 28, color: AppColors.borderInput),
            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppIcon(item.icon, size: 13, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          item.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TradeStyle.bold(12.5),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(item.label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TradeStyle.medium(10.5)),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// «التفاصيل» (إطار بنفسجي 104) وزر التواصل بالتدرّج مع دايرة الشات.
class TradeCardActions extends StatelessWidget {
  const TradeCardActions({required this.primaryLabel, required this.onPrimary, required this.onDetails, super.key});

  final String primaryLabel;
  final VoidCallback onPrimary;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: Row(
        children: [
          Expanded(
            child: TradeGradientButton(label: primaryLabel, onTap: onPrimary, height: 42),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 104,
            child: Material(
              color: AppColors.white,
              shape: const StadiumBorder(side: BorderSide(color: AppColors.primary, width: 1.2)),
              child: InkWell(
                onTap: onDetails,
                customBorder: const StadiumBorder(),
                child: Center(
                  child: Text(context.l10n.tradeDetails, style: TradeStyle.bold(13, color: AppColors.primary)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// زر بالتدرّج: النص بالبداية ودايرة الشات (أبيض 18%) بالنهاية.
/// [height] 42 على الكرت و58 بالشريط تحت التفاصيل.
class TradeGradientButton extends StatelessWidget {
  const TradeGradientButton({required this.label, required this.onTap, super.key, this.height = 58});

  final String label;
  final VoidCallback onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    final large = height > 50;
    final circle = large ? 42.0 : 30.0;
    return DecoratedBox(
      decoration: BoxDecoration(gradient: TradeStyle.gradient, borderRadius: BorderRadius.circular(height / 2)),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            unawaited(HapticFeedback.lightImpact());
            onTap();
          },
          borderRadius: BorderRadius.circular(height / 2),
          child: SizedBox(
            height: height,
            child: Padding(
              padding: EdgeInsetsDirectional.only(start: large ? 24 : 16, end: large ? 8 : 6),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TradeStyle.bold(large ? 15.5 : 13, color: AppColors.white),
                    ),
                  ),
                  Container(
                    width: circle,
                    height: circle,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.18), shape: BoxShape.circle),
                    child: AppIcon(AppIcons.chat, size: large ? 18 : 15, color: AppColors.white),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// حالة القائمة لما تكون فاضية أو فيها خطأ.
class TradeMessage extends StatelessWidget {
  const TradeMessage({
    required this.icon,
    required this.title,
    required this.action,
    required this.onAction,
    super.key,
    this.body,
  });

  final String icon;
  final String title;
  final String? body;
  final String action;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.lavender, shape: BoxShape.circle),
            child: AppIcon(icon, size: 28, color: AppColors.primary),
          ),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center, style: TradeStyle.bold(14)),
          if (body case final body?) ...[
            const SizedBox(height: 4),
            Text(body, textAlign: TextAlign.center, style: TradeStyle.medium(12)),
          ],
          TextButton(onPressed: onAction, child: Text(action)),
        ],
      ),
    );
  }
}
