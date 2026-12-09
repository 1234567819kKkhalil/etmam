import 'dart:async';

import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/utils/thousands_formatter.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// نتيجة النافذة: `(cap: ...)` = طبّق، `(cap: null)` = ألغِ الفلتر، و null = سكّرها بدون إشي.
typedef PriceFilterResult = ({PriceCap? cap});

/// «حدّد سقف السعر» (فيجما 212:1165، 539:1215، 539:754).
Future<PriceFilterResult?> showPriceFilterSheet(BuildContext context, {required Country country, PriceCap? current}) {
  return showModalBottomSheet<PriceFilterResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.white,
    barrierColor: AppColors.shade.withValues(alpha: 0.55),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    sheetAnimationStyle: const AnimationStyle(duration: Duration(milliseconds: 300), curve: Curves.easeOut),
    builder: (context) => _PriceFilterSheet(initial: current ?? PriceCap(amount: 0, country: country)),
  );
}

class _PriceFilterSheet extends StatefulWidget {
  const _PriceFilterSheet({required this.initial});

  final PriceCap initial;

  @override
  State<_PriceFilterSheet> createState() => _PriceFilterSheetState();
}

class _PriceFilterSheetState extends State<_PriceFilterSheet> {
  late Country _currency = widget.initial.country;
  late final TextEditingController _amount = TextEditingController(
    text: widget.initial.amount > 0 ? ThousandsFormatter.format(widget.initial.amount) : '',
  );

  int? get _value => ThousandsFormatter.parse(_amount.text);

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _pickQuick(num amount) {
    unawaited(HapticFeedback.selectionClick());
    setState(() => _amount.text = ThousandsFormatter.format(amount));
  }

  void _changeCurrency(Country country) {
    if (country == _currency) return;
    // الأرقام الجاهزة بتختلف بين الريال والدينار، فبنرجع لأقرب اقتراح بالعملة الجديدة
    setState(() {
      _currency = country;
      _amount.text = ThousandsFormatter.format(PriceCap.quickPicksFor(country)[1]);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final quick = PriceCap.quickPicksFor(_currency);
    final hint = AppTextStyles.tiny.copyWith(color: AppColors.textTertiary, height: 1.2);

    return Padding(
      padding: EdgeInsets.fromLTRB(24, 10, 24, 12 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: const Color(0xFFE1D4F3), borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l10n.priceFilterTitle,
            style: AppTextStyles.bodyLg.copyWith(fontWeight: FontWeight.w700, color: AppColors.primaryInk, height: 1.2),
          ),
          const SizedBox(height: 6),
          Text('${l10n.priceFilterSubtitle} ${_currency.flag}', style: hint),
          const SizedBox(height: 18),
          Text(l10n.priceLessThan, style: AppTextStyles.tinyMedium.copyWith(fontSize: 11.5, height: 1.2)),
          const SizedBox(height: 8),
          _AmountField(controller: _amount, currency: _currency, onCurrencyChanged: _changeCurrency),
          const SizedBox(height: 18),
          Text(l10n.quickPicks, style: AppTextStyles.tinyMedium.copyWith(color: AppColors.textTertiary, height: 1.2)),
          const SizedBox(height: 9),
          ListenableBuilder(
            listenable: _amount,
            builder: (context, _) => Row(
              children: [
                for (var i = 0; i < quick.length; i++) ...[
                  if (i > 0) const SizedBox(width: 8),
                  Expanded(
                    child: _QuickChip(
                      label: CurrencyFormatter.compact(quick[i]),
                      selected: _value == quick[i],
                      onTap: () => _pickQuick(quick[i]),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(color: const Color(0xFFF7F5FB), borderRadius: BorderRadius.circular(14)),
            child: Text(
              Country.values.map((c) => '${c.nameAr} ${c.currencySymbol}').join(' · '),
              style: AppTextStyles.tiny.copyWith(color: const Color(0xFF6E6E78), height: 18 / 11),
            ),
          ),
          const SizedBox(height: 16),
          ListenableBuilder(
            listenable: _amount,
            builder: (context, _) {
              final value = _value;
              return SizedBox(
                width: double.infinity,
                height: 48,
                child: FilledButton(
                  onPressed: value == null || value == 0
                      ? null
                      : () =>
                            Navigator.of(context)
                                .pop<PriceFilterResult>((cap: PriceCap(amount: value, country: _currency))),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primaryDeep,
                    disabledBackgroundColor: AppColors.surfaceSunken,
                    shape: const StadiumBorder(),
                    textStyle: AppTextStyles.bodySm.copyWith(fontWeight: FontWeight.w700),
                  ),
                  child: Text(l10n.applyFilter),
                ),
              );
            },
          ),
          const SizedBox(height: 4),
          Center(
            child: TextButton(
              onPressed: () => Navigator.of(context).pop<PriceFilterResult>((cap: null)),
              child: Text(l10n.clearFilter, style: AppTextStyles.captionMedium.copyWith(color: AppColors.violet)),
            ),
          ),
        ],
      ),
    );
  }
}

/// حقل المبلغ: الرقم كبير بنفسجي، وزر العملة («ر.س ⌄») بيفتح قائمة الدول.
class _AmountField extends StatelessWidget {
  const _AmountField({required this.controller, required this.currency, required this.onCurrencyChanged});

  final TextEditingController controller;
  final Country currency;
  final ValueChanged<Country> onCurrencyChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.primaryDeep, width: 1.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              autofocus: controller.text.isEmpty,
              keyboardType: TextInputType.number,
              inputFormatters: [ThousandsFormatter()],
              style: AppTextStyles.h3.copyWith(color: AppColors.primaryInk, height: 1.2),
              decoration: InputDecoration(
                filled: false,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                isCollapsed: true,
                hintText: '0',
                hintStyle: AppTextStyles.h3.copyWith(color: AppColors.borderStrong, height: 1.2),
              ),
            ),
          ),
          const SizedBox(width: 8),
          _CurrencyMenu(selected: currency, onSelected: onCurrencyChanged),
        ],
      ),
    );
  }
}

class _CurrencyMenu extends StatelessWidget {
  const _CurrencyMenu({required this.selected, required this.onSelected});

  final Country selected;
  final ValueChanged<Country> onSelected;

  @override
  Widget build(BuildContext context) {
    final bold = AppTextStyles.caption.copyWith(color: AppColors.primaryInk, fontWeight: FontWeight.w700, height: 1.2);

    return PopupMenuButton<Country>(
      initialValue: selected,
      onSelected: onSelected,
      tooltip: context.l10n.currency,
      position: PopupMenuPosition.under,
      offset: const Offset(0, 8),
      color: AppColors.white,
      elevation: 8,
      shadowColor: AppColors.primary.withValues(alpha: 0.25),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      itemBuilder: (context) => [
        for (final country in Country.values)
          PopupMenuItem(
            value: country,
            height: 40,
            child: Row(
              children: [
                Text(country.flag, style: const TextStyle(fontSize: 14)),
                const SizedBox(width: 8),
                Text(country.nameAr, style: bold.copyWith(color: AppColors.textPrimary)),
                const SizedBox(width: 24),
                Text(country.currencySymbol, style: bold.copyWith(fontWeight: FontWeight.w400)),
                if (country == selected) ...[
                  const SizedBox(width: 6),
                  const Icon(Icons.check_rounded, size: 16, color: AppColors.primaryDeep),
                ],
              ],
            ),
          ),
      ],
      child: Container(
        width: 84,
        height: 32,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(10)),
        child: Text('${selected.currencySymbol}  ⌄', style: bold),
      ),
    );
  }
}

class _QuickChip extends StatelessWidget {
  const _QuickChip({required this.label, required this.selected, required this.onTap});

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
          duration: const Duration(milliseconds: 180),
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? AppColors.secondarySoft : AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? AppColors.secondary : Colors.transparent, width: 1.5),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: AppTextStyles.tiny.copyWith(
              fontSize: 11.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? AppColors.secondaryDeep : AppColors.textPrimary,
              height: 1.2,
            ),
          ),
        ),
      ),
    );
  }
}
