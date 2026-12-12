import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/business_catalog.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/utils/validators.dart';
import 'package:etmam/core/widgets/etmam_chip.dart';
import 'package:etmam/core/widgets/etmam_dropdown_field.dart';
import 'package:etmam/core/widgets/etmam_field_shell.dart';
import 'package:etmam/core/widgets/etmam_section_header.dart';
import 'package:etmam/core/widgets/etmam_selection_card.dart';
import 'package:etmam/core/widgets/etmam_text_field.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_flow_config.dart';
import 'package:etmam/features/profile/presentation/business_profile/business_form_controllers.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_cubit.dart';
import 'package:etmam/features/profile/presentation/business_profile/cubit/business_profile_state.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/logo_field.dart';
import 'package:etmam/features/profile/presentation/business_profile/widgets/sector_picker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// الخطوة 2: بيانات الوكالة / شركة التوزيع / المصنع أو المورد (فيجما A03).
class CompanyStep extends StatefulWidget {
  const CompanyStep({required this.number, required this.controllers, super.key});

  final int number;
  final BusinessFormControllers controllers;

  @override
  State<CompanyStep> createState() => _CompanyStepState();
}

class _CompanyStepState extends State<CompanyStep> {
  bool _showAllRegions = false;

  Future<void> _pickSectors(BusinessFlowConfig config, BusinessProfileState state) async {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final picked = await showSectorPicker(
      context,
      options: config.sectorOptions,
      initial: state.sectorIds,
      multi: config.multiSector,
      compact: config.usesIndustries,
      title: config.sheetTitle(l10n),
      subtitle: config.sheetSubtitle(l10n),
      confirmLabel: config.sheetConfirm(l10n),
    );
    if (picked != null) cubit.setSectors(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final config = cubit.config;
    final state = context.watch<BusinessProfileCubit>().state;
    final controllers = widget.controllers;

    final selectedSectors = [
      for (final id in state.sectorIds) ?BusinessCatalog.byId(config.sectorOptions, id),
    ];
    final currentYear = DateTime.now().year;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        EtmamSectionHeader(
          number: widget.number,
          title: config.sectionTitle(BusinessStep.company, l10n),
          subtitle: config.sectionSubtitle(BusinessStep.company, l10n),
        ),
        const SizedBox(height: 14),
        // الوكالة: الشعار بأول الخطوة
        if (config.logoStep == BusinessStep.company && config.logoRequired) ...[
          LogoField(config: config, logo: state.logo),
          const SizedBox(height: 14),
        ],
        EtmamTextField(
          label: config.companyNameLabel(l10n),
          controller: controllers.companyName,
          hint: l10n.companyNameHint,
          iconAsset: config.companyIcon,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.organizationName],
          validator: (value) => (value == null || value.trim().length < 2) ? l10n.companyNameRequired : null,
        ),
        if (config.hasBrandName) ...[
          const SizedBox(height: 14),
          EtmamTextField(
            label: l10n.brandName,
            controller: controllers.brandName,
            hint: l10n.brandNameHint,
            iconAsset: AppIcons.star,
            textInputAction: TextInputAction.next,
          ),
        ],
        if (config.hasEstablishedYear) ...[
          const SizedBox(height: 14),
          EtmamTextField(
            label: l10n.establishedYear,
            controller: controllers.establishedYear,
            hint: l10n.establishedYearHint,
            helper: l10n.establishedYearHelper,
            iconAsset: AppIcons.clock,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)],
            validator: (value) {
              final year = int.tryParse(value ?? '');
              return (year == null || year < 1900 || year > currentYear) ? l10n.establishedYearInvalid : null;
            },
          ),
        ],
        if (config.hasSupplierType) ...[
          const SizedBox(height: 14),
          EtmamFieldShell(
            label: config.supplierTypeLabel(l10n),
            validate: () => state.supplierTypeId == null ? l10n.supplierTypeRequired : null,
            child: EtmamChoiceChips<CatalogItem>(
              options: BusinessCatalog.supplierTypes,
              selected: {?BusinessCatalog.byId(BusinessCatalog.supplierTypes, state.supplierTypeId)},
              labelOf: (type) => type.label,
              onToggle: (type) => cubit.selectSupplierType(type.id),
            ),
          ),
        ],
        const SizedBox(height: 14),
        _HeadquartersField(label: config.hqLabel(l10n), state: state),
        if (config.hasCoverage) ...[
          const SizedBox(height: 14),
          _CoverageField(
            state: state,
            showAll: _showAllRegions,
            onToggleShowAll: () => setState(() => _showAllRegions = !_showAllRegions),
          ),
        ],
        const SizedBox(height: 14),
        EtmamFieldShell(
          label: config.sectorLabel(l10n),
          helper: config.sectorHelper(l10n),
          validate: () => state.sectorIds.isEmpty ? config.sectorRequired(l10n) : null,
          child: EtmamSelectionCard(
            caption: config.sectorCaption(l10n, selectedSectors.length),
            value: selectedSectors.isEmpty ? null : selectedSectors.map((s) => s.label).join(' · '),
            iconAsset: config.multiSector
                ? AppIcons.truck
                : (selectedSectors.isEmpty ? AppIcons.store : (selectedSectors.first.icon ?? AppIcons.store)),
            placeholder: config.sectorPlaceholder(l10n),
            changeLabel: l10n.change,
            onTap: () => _pickSectors(config, state),
          ),
        ),
        if (config.hasShipping) ...[
          const SizedBox(height: 14),
          EtmamFieldShell(
            label: l10n.shippingScope,
            helper: l10n.shippingHelper,
            validate: () => state.shippingIds.isEmpty ? l10n.shippingRequired : null,
            child: EtmamChoiceChips<CatalogItem>(
              options: config.shippingOptions,
              selected: {
                for (final id in state.shippingIds) ?BusinessCatalog.byId(config.shippingOptions, id),
              },
              labelOf: (scope) => scope.label,
              onToggle: (scope) => cubit.toggleShipping(scope.id),
            ),
          ),
        ],
        // المنتجات والمصنع: الشعار الاختياري بآخر الخطوة
        if (config.logoStep == BusinessStep.company && !config.logoRequired) ...[
          const SizedBox(height: 14),
          LogoField(config: config, logo: state.logo),
        ],
      ],
    );
  }
}

class _HeadquartersField extends StatelessWidget {
  const _HeadquartersField({required this.label, required this.state});

  final String label;
  final BusinessProfileState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    return EtmamFieldShell(
      label: label,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: EtmamDropdownField<Country>(
              label: l10n.country,
              value: state.hqCountry,
              items: Country.values,
              itemLabel: (country) => country.nameAr,
              onChanged: (country) {
                if (country != null) cubit.setHqCountry(country);
              },
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: EtmamDropdownField<String>(
              label: l10n.city,
              value: state.hqCity,
              hint: l10n.choose,
              items: state.hqCountry.cities,
              itemLabel: (city) => city,
              onChanged: cubit.selectHqCity,
              validator: Validators.requiredSelection(l10n.cityRequired),
            ),
          ),
        ],
      ),
    );
  }
}

/// مناطق التغطية (موزّع): مناطق المملكة إذا المقر بالسعودية، وإلا مدن الدولة.
class _CoverageField extends StatelessWidget {
  const _CoverageField({required this.state, required this.showAll, required this.onToggleShowAll});

  final BusinessProfileState state;
  final bool showAll;
  final VoidCallback onToggleShowAll;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cubit = context.read<BusinessProfileCubit>();
    final options = state.hqCountry == Country.saudi
        ? BusinessCatalog.saudiRegions
        : [for (final city in state.hqCountry.cities) CatalogItem(city, city)];
    final collapsible = options.length > BusinessCatalog.collapsedRegionsCount;
    final visible = (collapsible && !showAll) ? options.take(BusinessCatalog.collapsedRegionsCount).toList() : options;

    return EtmamFieldShell(
      label: l10n.coverageAreas,
      helper: l10n.coverageHelper,
      validate: () => state.coverageIds.isEmpty ? l10n.coverageRequired : null,
      child: EtmamChoiceChips<CatalogItem>(
        options: visible,
        selected: {for (final item in options) if (state.coverageIds.contains(item.id)) item},
        labelOf: (item) => item.label,
        onToggle: (item) => cubit.toggleCoverage(item.id),
        trailing: collapsible
            ? EtmamChip(label: showAll ? l10n.showLess : l10n.showMore, onTap: onToggleShowAll)
            : null,
      ),
    );
  }
}
