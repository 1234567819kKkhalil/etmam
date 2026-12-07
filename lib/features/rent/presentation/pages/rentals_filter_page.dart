import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/features/home/presentation/widgets/price_filter_sheet.dart';
import 'package:etmam/features/projects/presentation/widgets/filter_widgets.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_filter_cubit.dart';
import 'package:etmam/features/rent/presentation/widgets/rent_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// RL02 · فلتر الإيجار: نفس كروت فلتر المشاريع، وزايد «مدة الإيجار».
class RentalsFilterPage extends StatelessWidget {
  const RentalsFilterPage({super.key});

  Future<void> _pickCity(BuildContext context, Country country, String? current) async {
    final l10n = context.l10n;
    final picked = await showEtmamBottomSheet<({String? city})>(
      context,
      title: l10n.city,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final city in <String?>[null, ...country.cities])
            Builder(
              builder: (context) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(city ?? l10n.allCities, style: AppTextStyles.bodyMd),
                trailing: city == current ? const AppIcon(AppIcons.check, size: 18, color: AppColors.primary) : null,
                onTap: () => Navigator.of(context).pop((city: city)),
              ),
            ),
        ],
      ),
    );
    if (picked != null && context.mounted) context.read<RentalsFilterCubit>().selectCity(picked.city);
  }

  Future<void> _editPrice(BuildContext context) async {
    final cubit = context.read<RentalsFilterCubit>();
    final result = await showPriceFilterSheet(context, country: cubit.currency, current: cubit.state.filter.maxPrice);
    if (result != null) cubit.setPriceCap(result.cap);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocBuilder<RentalsFilterCubit, RentalsFilterState>(
          builder: (context, state) {
            final cubit = context.read<RentalsFilterCubit>();
            final filter = state.filter;
            final country = filter.country;
            final cap = filter.maxPrice;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilterHeader(title: l10n.rentFilterTitle, subtitle: l10n.rentFilterSubtitle),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    physics: const BouncingScrollPhysics(),
                    children: [
                      FilterGroup(
                        title: l10n.rentSections,
                        hint: l10n.rentSectionsHint(RentCategory.values.length),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            CategoryChip(
                              label: l10n.filterAll,
                              selected: filter.categories.isEmpty,
                              onTap: () => cubit.toggleCategory(null),
                            ),
                            for (final category in RentCategory.values)
                              CategoryChip(
                                label: category.label(l10n),
                                selected: filter.categories.contains(category),
                                onTap: () => cubit.toggleCategory(category),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilterGroup(
                        title: l10n.country,
                        hint: l10n.filterCountryHint,
                        child: Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            for (final option in Country.values)
                              CountryChip(
                                country: option,
                                selected: option == country,
                                onTap: () => cubit.selectCountry(option),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilterGroup(
                        title: l10n.city,
                        hint: country == null ? l10n.chooseCountryFirst : l10n.filterCitiesOf(country.nameAr),
                        child: CityField(
                          enabled: country != null,
                          value: filter.city ?? l10n.allCities,
                          onTap: () => _pickCity(context, country!, filter.city),
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilterGroup(
                        title: l10n.rentDurations,
                        hint: l10n.rentDurationsHint,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            CategoryChip(
                              label: l10n.filterAll,
                              selected: filter.durations.isEmpty,
                              onTap: () => cubit.toggleDuration(null),
                            ),
                            for (final duration in RentDuration.values)
                              CategoryChip(
                                label: duration.label(l10n),
                                selected: filter.durations.contains(duration),
                                onTap: () => cubit.toggleDuration(duration),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilterSwitchGroup(
                        title: cap == null
                            ? l10n.priceCapOff
                            : l10n.priceCapLabel(CurrencyFormatter.compact(cap.amount), cap.country.currencyNameAr),
                        hint: l10n.priceCapHint,
                        value: cap != null,
                        highlighted: cap != null,
                        onChanged: (enabled) => cubit.togglePriceCap(enabled: enabled),
                        trailing: EditAmountButton(onTap: () => _editPrice(context)),
                      ),
                      const SizedBox(height: 12),
                      FilterSwitchGroup(
                        title: l10n.verifiedOnlyTitle,
                        hint: l10n.verifiedOnlyHint,
                        value: filter.verifiedOnly,
                        onChanged: (value) => cubit.setVerifiedOnly(value: value),
                      ),
                    ],
                  ),
                ),
                FilterBottomBar(
                  count: state.count,
                  counting: state.counting,
                  countLabel: (count) => l10n.showRentalsCount(count, ProjectNumbers.format(count)),
                  onApply: () => context.pop(filter),
                  onClear: cubit.clear,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
