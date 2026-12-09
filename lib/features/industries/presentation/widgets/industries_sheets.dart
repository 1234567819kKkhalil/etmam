import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/widgets/country_flag_badge.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_sheets.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';
import 'package:etmam/features/industries/presentation/widgets/industry_labels.dart';
import 'package:flutter/material.dart';

/// SI-C01 · «نوع الصناعة».
Future<({Industry? value})?> showIndustrySheet(BuildContext context, {Industry? selected}) {
  final l10n = context.l10n;
  return showTradeOptionSheet<Industry>(
    context,
    title: l10n.industryType,
    hint: l10n.industryTypeHint,
    allLabel: l10n.industryAll,
    confirmLabel: l10n.industryConfirm,
    options: [
      for (final industry in Industry.values) (value: industry, label: industry.label(l10n), icon: industry.icon),
    ],
    selected: selected,
    compact: true,
  );
}

/// SI-F01 · «فلترة المصانع». null = سكّرها.
Future<FactoriesFilter?> showFactoriesFilterSheet(BuildContext context, {required FactoriesFilter filter}) {
  return showTradeSheet<FactoriesFilter>(context, builder: (_) => _FactoriesFilterSheet(filter: filter));
}

class _FactoriesFilterSheet extends StatefulWidget {
  const _FactoriesFilterSheet({required this.filter});

  final FactoriesFilter filter;

  @override
  State<_FactoriesFilterSheet> createState() => _FactoriesFilterSheetState();
}

class _FactoriesFilterSheetState extends State<_FactoriesFilterSheet> {
  late String? _city = widget.filter.city;
  late Industry? _industry = widget.filter.industry;

  Future<void> _pickCity() async {
    final l10n = context.l10n;
    final picked = await showTradeListPicker<String>(
      context,
      title: l10n.industryFactoryCity,
      allLabel: l10n.allCities,
      options: Country.saudi.cities,
      labelOf: (city) => city,
      selected: _city,
    );
    if (picked != null) setState(() => _city = picked.value);
  }

  Future<void> _pickIndustry() async {
    final picked = await showIndustrySheet(context, selected: _industry);
    if (picked != null) setState(() => _industry = picked.value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TradeSheetFrame(
      title: l10n.industryFilterTitle,
      hint: l10n.industryFilterHint,
      actionLabel: l10n.industryShowFactories,
      onAction: () => Navigator.of(context).pop(FactoriesFilter(city: _city, industry: _industry)),
      secondaryLabel: l10n.resetFilter,
      onSecondary: () => Navigator.of(context).pop(const FactoriesFilter()),
      children: [
        TradeFieldLabel(l10n.industryOrigin),
        TradePicker(
          value: l10n.industryOriginValue,
          leading: const CountryFlagBadge(country: Country.saudi, size: 22),
        ),
        const SizedBox(height: 12),
        TradeFieldLabel(l10n.industryFactoryCity),
        TradePicker(value: _city ?? l10n.allCities, onTap: _pickCity),
        const SizedBox(height: 12),
        TradeFieldLabel(l10n.industryType),
        TradePicker(value: _industry?.label(l10n) ?? l10n.industryAll, onTap: _pickIndustry),
      ],
    );
  }
}
