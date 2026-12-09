import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/trade_segment.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_labels.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:flutter/material.dart';

/// نافذة من تحت بستايل الفلاتر (r28، خلفية سودا 45%).
Future<T?> showTradeSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: Colors.black.withValues(alpha: 0.45),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: builder,
  );
}

/// هيكل النافذة: الشريطة، العنوان والشرح، المحتوى (بيسكرول)، الزر البرتقالي والزر التاني.
class TradeSheetFrame extends StatelessWidget {
  const TradeSheetFrame({
    required this.title,
    required this.hint,
    required this.children,
    required this.actionLabel,
    required this.onAction,
    required this.secondaryLabel,
    required this.onSecondary,
    super.key,
  });

  final String title;
  final String hint;
  final List<Widget> children;
  final String actionLabel;
  final VoidCallback onAction;
  final String secondaryLabel;
  final VoidCallback onSecondary;

  @override
  Widget build(BuildContext context) {
    final label = TradeStyle.medium(13, color: AppColors.textPrimary);
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 10, 24, 12 + MediaQuery.paddingOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 5,
              decoration: BoxDecoration(color: AppColors.grabber, borderRadius: BorderRadius.circular(3)),
            ),
          ),
          const SizedBox(height: 17),
          Text(title, style: TradeStyle.bold(18, color: AppColors.primaryInk)),
          const SizedBox(height: 4),
          Text(
            hint,
            style: TradeStyle.medium(12, color: AppColors.textTertiary).copyWith(fontWeight: FontWeight.w400),
          ),
          const SizedBox(height: 20),
          Flexible(
            child: SingleChildScrollView(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            height: 56,
            child: FilledButton(
              onPressed: onAction,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.secondary,
                shape: const StadiumBorder(),
                textStyle: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700),
              ),
              child: Text(actionLabel),
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton(
              onPressed: onSecondary,
              style: TextButton.styleFrom(foregroundColor: AppColors.textPrimary),
              child: Text(secondaryLabel, style: label),
            ),
          ),
        ],
      ),
    );
  }
}

/// عنوان الحقل بالنافذة («الدولة»).
class TradeFieldLabel extends StatelessWidget {
  const TradeFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(text, style: TradeStyle.medium(13, color: AppColors.textPrimary)),
    );
  }
}

/// الحقل الرمادي (52) بسهم؛ [onTap] null = ثابت (بلد المنشأ).
class TradePicker extends StatelessWidget {
  const TradePicker({required this.value, super.key, this.onTap, this.leading});

  final String value;
  final VoidCallback? onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surfaceSoft,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              if (leading case final leading?) ...[leading, const SizedBox(width: 10)],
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
                    style: TradeStyle.medium(14, color: AppColors.ink),
                  ),
                ),
              ),
              if (onTap != null) const AppIcon(AppIcons.chevronDown, size: 18, color: AppColors.textTertiary),
            ],
          ),
        ),
      ),
    );
  }
}

/// قائمة اختيار بسيطة (الدولة / المدينة) مع «الكل» بالأول. null = سكّرها.
Future<({T? value})?> showTradeListPicker<T>(
  BuildContext context, {
  required String title,
  required String allLabel,
  required List<T> options,
  required String Function(T value) labelOf,
  T? selected,
}) {
  return showEtmamBottomSheet<({T? value})>(
    context,
    title: title,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final option in <T?>[null, ...options])
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(option == null ? allLabel : labelOf(option), style: AppTextStyles.bodyMd),
            trailing: option == selected ? const AppIcon(AppIcons.check, size: 18, color: AppColors.primary) : null,
            onTap: () => Navigator.of(context).pop((value: option)),
          ),
      ],
    ),
  );
}

/// خيار بنافذة الأقسام.
typedef TradeOption<T> = ({T value, String label, String icon});

/// VD-C01 / VD-C02 / VD-C03 / SI-C01: «كل الأقسام» بعرض كامل وتحته الأقسام عمودين.
/// بيرجع الاختيار (null بـ value = الكل)، أو null إذا انلغت.
Future<({T? value})?> showTradeOptionSheet<T>(
  BuildContext context, {
  required String title,
  required String hint,
  required String allLabel,
  required String confirmLabel,
  required List<TradeOption<T>> options,
  T? selected,
  bool compact = false,
}) {
  return showTradeSheet<({T? value})>(
    context,
    builder: (_) => _OptionSheet<T>(
      title: title,
      hint: hint,
      allLabel: allLabel,
      confirmLabel: confirmLabel,
      options: options,
      selected: selected,
      compact: compact,
    ),
  );
}

class _OptionSheet<T> extends StatefulWidget {
  const _OptionSheet({
    required this.title,
    required this.hint,
    required this.allLabel,
    required this.confirmLabel,
    required this.options,
    required this.selected,
    required this.compact,
  });

  final String title;
  final String hint;
  final String allLabel;
  final String confirmLabel;
  final List<TradeOption<T>> options;
  final T? selected;
  final bool compact;

  @override
  State<_OptionSheet<T>> createState() => _OptionSheetState<T>();
}

class _OptionSheetState<T> extends State<_OptionSheet<T>> {
  late T? _selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    final options = widget.options;
    return TradeSheetFrame(
      title: widget.title,
      hint: widget.hint,
      actionLabel: widget.confirmLabel,
      onAction: () => Navigator.of(context).pop((value: _selected)),
      secondaryLabel: context.l10n.cancel,
      onSecondary: () => Navigator.of(context).pop(),
      children: [
        _OptionTile(
          label: widget.allLabel,
          icon: AppIcons.list,
          selected: _selected == null,
          compact: widget.compact,
          onTap: () => setState(() => _selected = null),
        ),
        for (var i = 0; i < options.length; i += 2) ...[
          const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final option in [options[i], if (i + 1 < options.length) options[i + 1]]) ...[
                  if (option != options[i]) const SizedBox(width: 8),
                  Expanded(
                    child: _OptionTile(
                      label: option.label,
                      icon: option.icon,
                      selected: _selected == option.value,
                      compact: widget.compact,
                      onTap: () => setState(() => _selected = option.value),
                    ),
                  ),
                ],
                if (i + 1 >= options.length) ...[const SizedBox(width: 8), const Expanded(child: SizedBox())],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.compact,
    required this.onTap,
  });

  final String label;
  final String icon;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  static const Duration _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final radio = compact ? 18.0 : 20.0;
    final box = compact ? 32.0 : 34.0;
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: _duration,
          constraints: BoxConstraints(minHeight: compact ? 52 : 56),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.lavender : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: selected ? AppColors.primary : Colors.transparent, width: 1.5),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: _duration,
                width: box,
                height: box,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? null : AppColors.white,
                  gradient: selected ? TradeStyle.gradient : null,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: AppIcon(icon, size: compact ? 16 : 17, color: selected ? AppColors.white : AppColors.primary),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: TradeStyle.bold(
                    11.5,
                    color: selected ? AppColors.primary : AppColors.ink,
                  ).copyWith(height: 15 / 11.5),
                ),
              ),
              const SizedBox(width: 6),
              AnimatedContainer(
                duration: _duration,
                width: radio,
                height: radio,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? null : AppColors.white,
                  gradient: selected ? TradeStyle.gradient : null,
                  border: selected ? null : Border.all(color: AppColors.radioBorder, width: 1.5),
                ),
                child: selected ? AppIcon(AppIcons.check, size: radio * 0.6, color: AppColors.white) : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// أقسام الوكالات والمنتجات (12) أو التوزيع (17) بأيقوناتها.
List<TradeOption<TradeCategory>> tradeCategoryOptions(BuildContext context, TradeSegment segment) {
  final l10n = context.l10n;
  final values = segment == TradeSegment.distributors ? TradeCategory.distribution : TradeCategory.agencies;
  return [for (final category in values) (value: category, label: category.label(l10n), icon: category.icon)];
}

/// VD-C01 / VD-C02 / VD-C03.
Future<({TradeCategory? value})?> showTradeCategorySheet(
  BuildContext context, {
  required TradeSegment segment,
  TradeCategory? selected,
}) {
  final l10n = context.l10n;
  final (title, hint) = switch (segment) {
    TradeSegment.agencies => (l10n.tradeAgencyCategory, l10n.tradeAgencyCategoryHint),
    TradeSegment.distributors => (l10n.tradeDistributionCategory, l10n.tradeDistributionCategoryHint),
    TradeSegment.products => (l10n.tradeProductsCategory, l10n.tradeProductsCategoryHint),
  };
  return showTradeOptionSheet<TradeCategory>(
    context,
    title: title,
    hint: hint,
    allLabel: l10n.allSections,
    confirmLabel: l10n.tradeConfirmCategory,
    options: tradeCategoryOptions(context, segment),
    selected: selected,
  );
}

/// VD-F01 / VD-F02 / VD-F03: الدولة، المدينة، (نوع التوزيع)، والقسم. null = سكّرها.
Future<TradeFilter?> showTradeFilterSheet(
  BuildContext context, {
  required TradeSegment segment,
  required TradeFilter filter,
}) {
  return showTradeSheet<TradeFilter>(
    context,
    builder: (_) => _TradeFilterSheet(segment: segment, filter: filter),
  );
}

class _TradeFilterSheet extends StatefulWidget {
  const _TradeFilterSheet({required this.segment, required this.filter});

  final TradeSegment segment;
  final TradeFilter filter;

  @override
  State<_TradeFilterSheet> createState() => _TradeFilterSheetState();
}

class _TradeFilterSheetState extends State<_TradeFilterSheet> {
  late Country? _country = widget.filter.country;
  late String? _city = widget.filter.city;
  late TradeCategory? _category = widget.filter.category;
  late DistributionType? _type = widget.filter.distributionType;

  Future<void> _pickCountry() async {
    final l10n = context.l10n;
    final picked = await showTradeListPicker<Country>(
      context,
      title: l10n.country,
      allLabel: l10n.tradeAllCountries,
      options: Country.values,
      labelOf: (country) => '${country.nameAr} ${country.flag}',
      selected: _country,
    );
    if (picked == null || picked.value == _country) return;
    // مدن الدولة القديمة ما إلها معنى
    setState(() {
      _country = picked.value;
      _city = null;
    });
  }

  Future<void> _pickCity() async {
    final country = _country;
    if (country == null) return;
    final l10n = context.l10n;
    final picked = await showTradeListPicker<String>(
      context,
      title: l10n.city,
      allLabel: l10n.allCities,
      options: country.cities,
      labelOf: (city) => city,
      selected: _city,
    );
    if (picked != null) setState(() => _city = picked.value);
  }

  Future<void> _pickCategory() async {
    final picked = await showTradeCategorySheet(context, segment: widget.segment, selected: _category);
    if (picked != null) setState(() => _category = picked.value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final country = _country;
    final (title, hint, action, categoryLabel) = switch (widget.segment) {
      TradeSegment.agencies => (
        l10n.tradeFilterAgencies,
        l10n.tradeFilterAgenciesHint,
        l10n.tradeShowAgencies,
        l10n.tradeAgencyCategory,
      ),
      TradeSegment.distributors => (
        l10n.tradeFilterDistributors,
        l10n.tradeFilterDistributorsHint,
        l10n.tradeShowDistributors,
        l10n.tradeDistributionCategory,
      ),
      TradeSegment.products => (
        l10n.tradeFilterProducts,
        l10n.tradeFilterProductsHint,
        l10n.tradeShowProducts,
        l10n.tradeProductsCategory,
      ),
    };

    return TradeSheetFrame(
      title: title,
      hint: hint,
      actionLabel: action,
      onAction: () =>
          Navigator.of(context)
              .pop(TradeFilter(country: _country, city: _city, category: _category, distributionType: _type)),
      secondaryLabel: l10n.resetFilter,
      onSecondary: () => Navigator.of(context).pop(const TradeFilter()),
      children: [
        TradeFieldLabel(l10n.country),
        TradePicker(
          value: country == null ? l10n.tradeAllCountries : '${country.nameAr} ${country.flag}',
          onTap: _pickCountry,
        ),
        const SizedBox(height: 12),
        TradeFieldLabel(l10n.city),
        TradePicker(value: _city ?? l10n.allCities, onTap: country == null ? null : _pickCity),
        if (widget.segment == TradeSegment.distributors) ...[
          const SizedBox(height: 12),
          TradeFieldLabel(l10n.tradeDistributionType),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final type in <DistributionType?>[null, ...DistributionType.values])
                TradeChoiceChip(
                  label: type == null ? l10n.tradeAll : type.label(l10n),
                  selected: type == _type,
                  onTap: () => setState(() => _type = type),
                ),
            ],
          ),
        ],
        const SizedBox(height: 12),
        TradeFieldLabel(categoryLabel),
        TradePicker(value: _category?.label(l10n) ?? l10n.allSections, onTap: _pickCategory),
      ],
    );
  }
}

/// شيب اختيار (نوع التوزيع): المختار بالتدرّج.
class TradeChoiceChip extends StatelessWidget {
  const TradeChoiceChip({required this.label, required this.selected, required this.onTap, super.key});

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
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? null : AppColors.surfaceSoft,
            gradient: selected ? TradeStyle.gradient : null,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(label, style: TradeStyle.bold(12.5, color: selected ? AppColors.white : AppColors.ink)),
        ),
      ),
    );
  }
}
