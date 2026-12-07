import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/presentation/widgets/listings_grid.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:etmam/features/projects/presentation/widgets/project_sort_sheet.dart';
import 'package:etmam/features/projects/presentation/widgets/projects_header.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/presentation/cubit/rentals_cubit.dart';
import 'package:etmam/features/rent/presentation/widgets/rent_labels.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// RL01 · كل الإيجارات: نفس شبكة المشاريع، والسعر مع المدة («4,500 ريال / شهر»).
class RentalsPage extends StatefulWidget {
  const RentalsPage({super.key});

  @override
  State<RentalsPage> createState() => _RentalsPageState();
}

class _RentalsPageState extends State<RentalsPage> {
  final _search = TextEditingController();
  Timer? _debounce;

  static const List<ProjectSort> _sorts = [
    ProjectSort.newest,
    ProjectSort.priceLow,
    ProjectSort.priceHigh,
    ProjectSort.mostViewed,
  ];

  RentalsCubit get _cubit => context.read<RentalsCubit>();

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String term) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => unawaited(_cubit.search(term)));
  }

  Future<void> _openFilter() async {
    final filter = await context.push<RentalsFilter>(AppRoutes.rentalsFilter, extra: _cubit.state.filter);
    if (filter != null) await _cubit.applyFilter(filter);
  }

  Future<void> _openSort() async {
    final sort = await showProjectSortSheet(context, current: _cubit.state.sort, options: _sorts);
    if (sort != null) await _cubit.sortBy(sort);
  }

  void _clearAll() {
    _search.clear();
    unawaited(_cubit.reset());
  }

  String _categories(RentalsFilter filter) {
    final l10n = context.l10n;
    if (filter.categories.isEmpty) return l10n.allRentSections;
    if (filter.categories.length == 1) return filter.categories.first.label(l10n);
    return l10n.projectsSectionsCount(filter.categories.length);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocBuilder<RentalsCubit, RentalsState>(
          builder: (context, state) {
            final categories = _categories(state.filter);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProjectsHeader(
                  title: l10n.rentalsTitle,
                  subtitle: state.isFirstLoad
                      ? categories
                      : '${l10n.rentalsCount(state.count, ProjectNumbers.format(state.count))} · $categories',
                  searchController: _search,
                  onSearchChanged: _onSearch,
                  onFilterTap: _openFilter,
                  activeFilters: state.filter.activeCount,
                ),
                Expanded(
                  child: ListingsGrid(
                    itemCount: state.items.length,
                    firstLoad: state.isFirstLoad,
                    failed: state.status == LoadStatus.failure && state.items.isEmpty,
                    errorMessage: state.errorMessage,
                    loadingMore: state.loadingMore,
                    summary: '$categories · ${state.sort.label(l10n)}',
                    emptyTitle: l10n.noRentalsTitle,
                    onRetry: _cubit.load,
                    onLoadMore: _cubit.loadMore,
                    onSortTap: _openSort,
                    onClear: _clearAll,
                    itemBuilder: (context, index) {
                      final rental = state.items[index];
                      return ListingGridTile(
                        listing: rental,
                        index: index,
                        route: AppRoutes.rentalDetails(rental.id),
                        badge: (label: rental.category.label(l10n), color: AppColors.shade.withValues(alpha: 0.55)),
                        cornerBadge: rental.isNew ? (label: l10n.rentBadge, color: AppColors.primaryVivid) : null,
                        priceCaption: rental.duration.per(l10n, rental.country, nightly: true),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
