import 'package:etmam/core/constants/app_assets.dart';
import 'package:etmam/core/constants/cities.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/core/theme/app_text_styles.dart';
import 'package:etmam/core/utils/currency_formatter.dart';
import 'package:etmam/core/widgets/app_icon.dart';
import 'package:etmam/core/widgets/etmam_bottom_sheet.dart';
import 'package:etmam/features/home/presentation/widgets/price_filter_sheet.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_filter_cubit.dart';
import 'package:etmam/features/projects/presentation/projects_market.dart';
import 'package:etmam/features/projects/presentation/widgets/filter_widgets.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// SP02 / SM02 · الفلتر بشاشة كاملة (البيع والسوم).
/// كل تغيير بيحدّث «عرض N مشروع»، والفلتر ما بيتطبّق إلا لما يضغط عليه.
/// [withSearch]: شاشة البحث من الرئيسية: حقل بحث فوق الفلتر، و«عرض النتائج» بيفتح قائمة المشاريع.
class ProjectsFilterPage extends StatefulWidget {
  const ProjectsFilterPage({required this.market, super.key, this.withSearch = false});

  final ProjectsMarket market;
  final bool withSearch;

  @override
  State<ProjectsFilterPage> createState() => _ProjectsFilterPageState();
}

class _ProjectsFilterPageState extends State<ProjectsFilterPage> {
  final _search = TextEditingController();

  ProjectsMarket get market => widget.market;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _apply(ProjectsFilter filter) {
    if (!widget.withSearch) {
      context.pop(filter);
      return;
    }
    final args = (filter: filter, search: _search.text);
    context.pushReplacement(AppRoutes.projects, extra: args);
  }

  void _clear(ProjectsFilterCubit cubit) {
    _search.clear();
    cubit.clear();
  }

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
    if (picked != null && context.mounted) context.read<ProjectsFilterCubit>().selectCity(picked.city);
  }

  /// SP03 · «حدّد سقف السعر» (نفس نافذة الرئيسية).
  Future<void> _editPrice(BuildContext context) async {
    final cubit = context.read<ProjectsFilterCubit>();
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
        body: BlocBuilder<ProjectsFilterCubit, ProjectsFilterState>(
          builder: (context, state) {
            final cubit = context.read<ProjectsFilterCubit>();
            final filter = state.filter;
            final country = filter.country;
            final cap = filter.maxPrice;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FilterHeader(
                  title: widget.withSearch ? l10n.searchFilterTitle : market.filterTitle(l10n),
                  subtitle: widget.withSearch ? l10n.searchFilterSubtitle : market.filterSubtitle(l10n),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    physics: const BouncingScrollPhysics(),
                    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                    children: [
                      if (widget.withSearch) ...[
                        FilterGroup(
                          title: l10n.search,
                          child: FilterSearchField(controller: _search, onSubmitted: (_) => _apply(filter)),
                        ),
                        const SizedBox(height: 12),
                      ],
                      FilterGroup(
                        title: l10n.filterSections,
                        hint: l10n.filterSectionsHint(market.categories.length),
                        child: GridView.count(
                          crossAxisCount: 3,
                          mainAxisSpacing: 8,
                          crossAxisSpacing: 8,
                          childAspectRatio: 0.95,
                          shrinkWrap: true,
                          padding: EdgeInsets.zero,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            CategoryGridTile(
                              label: l10n.filterAll,
                              selected: filter.allCategories,
                              onTap: () => cubit.toggleCategory(null),
                            ),
                            for (final category in market.categories) ...[
                              CategoryGridTile(
                                label: category.label(l10n),
                                image: category.image,
                                selected: filter.categories.contains(category),
                                onTap: () => cubit.toggleCategory(category),
                              ),
                              // الأقسام الفرعية بتطلع بس لما يختار أبوها («السيارات» ← «اللوحات المميزة»)
                              if (category.subcategories.isNotEmpty &&
                                  (filter.categories.contains(category) ||
                                      category.subcategories.any(filter.categories.contains)))
                                for (final subcategory in category.subcategories)
                                  CategoryGridTile(
                                    label: subcategory.label(l10n),
                                    image: subcategory.image,
                                    selected: filter.categories.contains(subcategory),
                                    onTap: () => cubit.toggleCategory(subcategory),
                                  ),
                            ],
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
                      if (market.hasEndingSoon) ...[
                        const SizedBox(height: 12),
                        FilterSwitchGroup(
                          title: l10n.endingSoonBadge,
                          hint: l10n.endingSoonFilterHint,
                          value: filter.endingSoon,
                          onChanged: (value) => cubit.setEndingSoon(value: value),
                        ),
                      ],
                    ],
                  ),
                ),
                FilterBottomBar(
                  count: state.count,
                  counting: state.counting,
                  countLabel: (count) => market.showCount(l10n, count),
                  onApply: () => _apply(filter),
                  onClear: () => _clear(cubit),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
