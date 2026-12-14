import 'dart:async';

import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/features/financing/presentation/widgets/financing_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// كرت أبيض بالفلتر (SP02): عنوان 13 بولد وسطر رمادي تحته، والمحتوى.
class FilterGroup extends StatelessWidget {
  const FilterGroup({required this.title, required this.child, super.key, this.hint});

  final String title;
  final String? hint;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderFaint),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: FilterText.title),
          if (hint != null) ...[
            const SizedBox(height: 4),
            Text(hint!, style: FilterText.hint),
          ],
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

/// كرت فيه عنوان وسطر تحته ومفتاح تشغيل (سقف السعر، الموثوقين بس).
class FilterSwitchGroup extends StatelessWidget {
  const FilterSwitchGroup({
    required this.title,
    required this.hint,
    required this.value,
    required this.onChanged,
    super.key,
    this.highlighted = false,
    this.trailing,
  });

  final String title;
  final String hint;
  final bool value;
  final ValueChanged<bool> onChanged;

  /// الخلفية الخوخية لما يكون سقف السعر مفعّل.
  final bool highlighted;

  /// زر قبل المفتاح (✎ تعديل المبلغ).
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: highlighted ? AppColors.peach : AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: highlighted ? AppColors.peachBorder : AppColors.borderFaint),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  layoutBuilder: (current, previous) =>
                      Stack(alignment: AlignmentDirectional.centerStart, children: [...previous, ?current]),
                  child: Text(title, key: ValueKey(title), style: FilterText.title),
                ),
                const SizedBox(height: 8),
                Text(hint, style: FilterText.hint),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (trailing != null) ...[trailing!, const SizedBox(width: 8)],
          EtmamToggle(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

/// حقل البحث بشاشة البحث والفلتر (من الرئيسية): أيقونة بحث وزر مسح.
class FilterSearchField extends StatelessWidget {
  const FilterSearchField({required this.controller, super.key, this.onSubmitted});

  final TextEditingController controller;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextField(
      controller: controller,
      autofocus: true,
      textInputAction: TextInputAction.search,
      onSubmitted: onSubmitted,
      textAlignVertical: TextAlignVertical.center,
      style: AppTextStyles.bodySm.copyWith(color: AppColors.ink),
      decoration: InputDecoration(
        hintText: l10n.homeSearchHint,
        contentPadding: const EdgeInsetsDirectional.symmetric(horizontal: 12, vertical: 14),
        prefixIcon: const Padding(
          padding: EdgeInsetsDirectional.only(start: 12, end: 8),
          child: AppIcon(AppIcons.search, size: 20, color: AppColors.textMuted),
        ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: ListenableBuilder(
          listenable: controller,
          builder: (context, _) => controller.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: l10n.clear,
                  onPressed: controller.clear,
                  icon: const AppIcon(AppIcons.x, size: 16, color: AppColors.textMuted),
                ),
        ),
        suffixIconConstraints: const BoxConstraints(),
      ),
    );
  }
}

abstract final class FilterText {
  static TextStyle get title =>
      AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700, color: AppColors.primaryInk, height: 1.2);

  static TextStyle get hint => AppTextStyles.tiny.copyWith(fontSize: 10, color: AppColors.textMuted, height: 1.2);
}

/// مفتاح التشغيل البرتقالي (44×26) مثل فيجما.
class EtmamToggle extends StatelessWidget {
  const EtmamToggle({required this.value, required this.onChanged, super.key});

  final bool value;
  final ValueChanged<bool> onChanged;

  static const Duration _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      toggled: value,
      child: GestureDetector(
        onTap: () {
          unawaited(HapticFeedback.selectionClick());
          onChanged(!value);
        },
        child: AnimatedContainer(
          duration: _duration,
          width: 44,
          height: 26,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: value ? AppColors.secondary : AppColors.border,
            borderRadius: BorderRadius.circular(13),
          ),
          child: AnimatedAlign(
            duration: _duration,
            curve: Curves.easeOutCubic,
            // مفعّل = الدائرة باليسار (مثل فيجما بالعربي)
            alignment: value ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: AppColors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: AppColors.shade.withValues(alpha: 0.2), blurRadius: 3, offset: const Offset(0, 1)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// شيب قسم (30، أو 38 مع صورة)، دائري. المختار برتقالي.
class CategoryChip extends StatelessWidget {
  const CategoryChip({required this.label, required this.selected, required this.onTap, this.image, super.key});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// صورة القسم (دائرة صغيرة قبل الاسم).
  final String? image;

  @override
  Widget build(BuildContext context) {
    final image = this.image;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          height: image == null ? 30 : 38,
          padding: EdgeInsetsDirectional.only(start: image == null ? 12 : 4, end: 12),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.secondary : AppColors.chipSurface,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(color: selected ? AppColors.secondary : AppColors.borderFaint),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (image != null) ...[
                ClipOval(child: Image.asset(image, width: 30, height: 30, fit: BoxFit.cover, cacheWidth: 90)),
                const SizedBox(width: 6),
              ],
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 180),
                style: AppTextStyles.tiny.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: selected ? AppColors.white : AppColors.ink,
                  height: 1.2,
                ),
                child: Text(label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// شبكة أقسام الفلتر: 3 مربعات بكل صف (جوا [FilterGroup]، بدون سكرول خاص فيها).
class CategoryGrid extends StatelessWidget {
  const CategoryGrid({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 3,
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 0.8,
      shrinkWrap: true,
      padding: EdgeInsets.zero,
      physics: const NeverScrollableScrollPhysics(),
      children: children,
    );
  }
}

/// مربع قسم بشبكة الفلتر: صورة القسم كبيرة وواضحة (عرض المربع) والاسم تحتها، والمختار برتقالي بـ ✓.
/// بلا صورة («الكل») بتطلع أيقونة القائمة.
class CategoryGridTile extends StatelessWidget {
  const CategoryGridTile({required this.label, required this.selected, required this.onTap, this.image, super.key});

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? image;

  @override
  Widget build(BuildContext context) {
    final image = this.image;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 180),
          scale: selected ? 1 : 0.97,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: selected ? AppColors.secondarySoft : AppColors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: selected ? AppColors.secondary : AppColors.borderFaint,
                width: selected ? 1.5 : 1,
              ),
            ),
            child: Column(
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: image == null
                            ? const ColoredBox(
                                color: AppColors.lavender,
                                child: Center(child: AppIcon(AppIcons.list, size: 28, color: AppColors.primary)),
                              )
                            : Image.asset(image, fit: BoxFit.cover, cacheWidth: 300),
                      ),
                      if (selected)
                        PositionedDirectional(
                          top: 5,
                          end: 5,
                          child: Container(
                            width: 20,
                            height: 20,
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
                            child: const AppIcon(AppIcons.check, size: 12, color: AppColors.white),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 30,
                  child: Center(
                    child: Text(
                      label,
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.tiny.copyWith(
                        fontSize: 11.5,
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                        color: selected ? AppColors.secondaryDeep : AppColors.ink,
                        height: 1.2,
                      ),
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

/// كبسولة دولة (40): العلم والاسم، والمختارة خوخية بـ ✓.
class CountryChip extends StatelessWidget {
  const CountryChip({required this.country, required this.selected, required this.onTap, super.key});

  final Country country;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.secondaryDeep : AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 40,
          padding: const EdgeInsetsDirectional.only(start: 8, end: 14),
          decoration: BoxDecoration(
            color: selected ? AppColors.secondarySoft : AppColors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: selected ? AppColors.secondary : AppColors.borderFaint,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CountryFlagBadge(country: country),
              const SizedBox(width: 8),
              Text(
                country.nameAr,
                style: AppTextStyles.caption.copyWith(
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: color,
                  height: 1.2,
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 200),
                child: selected
                    ? Padding(
                        padding: const EdgeInsetsDirectional.only(start: 8),
                        child: Text(
                          '✓',
                          style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: color, height: 1.2),
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// حقل المدينة (44): القيمة وسهم «⌄».
class CityField extends StatelessWidget {
  const CityField({required this.value, required this.onTap, super.key, this.enabled = true});

  final String value;
  final VoidCallback onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.scaffold,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: enabled ? onTap : null,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.borderFaint),
          ),
          child: Row(
            children: [
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  layoutBuilder: (current, previous) =>
                      Stack(alignment: AlignmentDirectional.centerStart, children: [...previous, ?current]),
                  child: Text(
                    value,
                    key: ValueKey(value),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.labelMd.copyWith(
                      color: enabled ? AppColors.ink : AppColors.textMuted,
                      height: 1.2,
                    ),
                  ),
                ),
              ),
              Text(
                '⌄',
                style: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700, color: AppColors.textMuted, height: 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// الهيدر البنفسجي (118): إغلاق، «الفلتر» وسطر تحته.
class FilterHeader extends StatelessWidget {
  const FilterHeader({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    return Container(
      padding: EdgeInsets.fromLTRB(24, top + 8, 24, 16),
      decoration: const BoxDecoration(
        color: AppColors.primaryDeep,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HeaderBackButton(),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.h3.copyWith(color: AppColors.white, height: 1.2)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: AppTextStyles.tiny.copyWith(color: AppColors.white.withValues(alpha: 0.8), height: 1.2),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// زر ✎ الصغير بكرت سقف السعر (بيفتح SP03).
class EditAmountButton extends StatelessWidget {
  const EditAmountButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: context.l10n.editAmount,
      child: Material(
        color: AppColors.white,
        shape: const CircleBorder(side: BorderSide(color: AppColors.peachBorder)),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox.square(
            dimension: 32,
            child: Center(
              child: Text(
                '✎',
                style: AppTextStyles.bodyMd.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.secondaryDeep,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// «عرض 248 مشروع» البرتقالي و«مسح الكل».
class FilterBottomBar extends StatelessWidget {
  const FilterBottomBar({
    required this.count,
    required this.counting,
    required this.countLabel,
    required this.onApply,
    required this.onClear,
    super.key,
  });

  /// null = لسا ما وصل العدد.
  final int? count;
  final bool counting;

  /// «عرض 248 مشروع» حسب السوق.
  final String Function(int count) countLabel;
  final VoidCallback onApply;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final count = this.count;
    final label = count == null ? l10n.showResults : countLabel(count);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: AppColors.primary.withValues(alpha: 0.08), blurRadius: 16, offset: const Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 48,
                  child: FilledButton(
                    onPressed: count == 0 ? null : onApply,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.secondary,
                      disabledBackgroundColor: AppColors.surfaceSunken,
                      shape: const StadiumBorder(),
                      textStyle: AppTextStyles.bodyMd.copyWith(fontWeight: FontWeight.w700),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 200),
                            transitionBuilder: (child, animation) => FadeTransition(
                              opacity: animation,
                              child: SlideTransition(
                                position: Tween(begin: const Offset(0, 0.4), end: Offset.zero).animate(animation),
                                child: child,
                              ),
                            ),
                            child: Text(label, key: ValueKey(label), maxLines: 1, overflow: TextOverflow.ellipsis),
                          ),
                        ),
                        AnimatedSize(
                          duration: const Duration(milliseconds: 200),
                          child: counting
                              ? const Padding(
                                  padding: EdgeInsetsDirectional.only(start: 8),
                                  child: SizedBox.square(
                                    dimension: 14,
                                    child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.white),
                                  ),
                                )
                              : const SizedBox.shrink(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 100,
                height: 48,
                child: OutlinedButton(
                  onPressed: onClear,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ink,
                    side: const BorderSide(color: AppColors.borderFaint),
                    shape: const StadiumBorder(),
                    padding: EdgeInsets.zero,
                    textStyle: AppTextStyles.labelMd,
                  ),
                  child: Text(l10n.clearAll),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
