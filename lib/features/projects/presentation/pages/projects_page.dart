import 'dart:async';

import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/home/presentation/widgets/listing_card.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_cubit.dart';
import 'package:etmam/features/projects/presentation/cubit/projects_state.dart';
import 'package:etmam/features/projects/presentation/projects_market.dart';
import 'package:etmam/features/projects/presentation/widgets/listings_grid.dart';
import 'package:etmam/features/projects/presentation/widgets/project_labels.dart';
import 'package:etmam/features/projects/presentation/widgets/project_sort_sheet.dart';
import 'package:etmam/features/projects/presentation/widgets/projects_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// إضافات الكرت حسب السوق: شارة الزاوية («ينتهي قريباً»)، السطر تحت السعر («أعلى سوم · ...»)،
/// وشي فوق الصورة (قفل الخاص، ختم المباع).
typedef ProjectCardExtras = ({ListingCardBadge? corner, String? priceCaption, Widget? overlay});

/// SP01 / SM01 · قائمة المشاريع: شبكة كروت بعمودين، بحث، فلتر وترتيب.
/// نفس الشاشة للبيع والسوم، والفرق بالعناوين ([ProjectsMarket]) وإضافات الكرت.
class ProjectsPage<T extends SaleProject> extends StatefulWidget {
  const ProjectsPage({required this.market, super.key, this.cardExtras});

  final ProjectsMarket market;
  final ProjectCardExtras Function(BuildContext context, T project)? cardExtras;

  /// Hero بين صورة الكرت ومعرض التفاصيل.
  static String heroTag(String id) => ListingGridTile.heroTag(id);

  @override
  State<ProjectsPage<T>> createState() => _ProjectsPageState<T>();
}

class _ProjectsPageState<T extends SaleProject> extends State<ProjectsPage<T>> {
  final _search = TextEditingController();
  Timer? _debounce;

  ProjectsCubit<T> get _cubit => context.read<ProjectsCubit<T>>();
  ProjectsMarket get _market => widget.market;

  @override
  void initState() {
    super.initState();
    // جاي من شاشة البحث؟ كلمة البحث بتضل ظاهرة بالحقل
    _search.text = context.read<ProjectsCubit<T>>().state.search;
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  /// البحث بيستنّى 350ms بعد آخر حرف.
  void _onSearch(String term) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => unawaited(_cubit.search(term)));
  }

  Future<void> _openFilter() async {
    final args = (market: _market, filter: _cubit.state.filter);
    final filter = await context.push<ProjectsFilter>(AppRoutes.projectsFilter, extra: args);
    if (filter != null) await _cubit.applyFilter(filter);
  }

  Future<void> _openSort() async {
    final sort = await showProjectSortSheet(context, current: _cubit.state.sort, options: _market.sorts);
    if (sort != null) await _cubit.sortBy(sort);
  }

  void _clearAll() {
    _search.clear();
    unawaited(_cubit.reset());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.scaffold,
        body: BlocBuilder<ProjectsCubit<T>, ProjectsState<T>>(
          builder: (context, state) {
            final categories = state.filter.allCategories
                ? _market.allCategories(l10n)
                : state.filter.categoriesLabel(l10n);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProjectsHeader(
                  title: _market.title(l10n),
                  subtitle: state.isFirstLoad ? categories : '${_market.count(l10n, state.count)} · $categories',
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
                    emptyTitle: _market.emptyTitle(l10n),
                    onRetry: _cubit.load,
                    onLoadMore: _cubit.loadMore,
                    onSortTap: _openSort,
                    onClear: _clearAll,
                    itemBuilder: (context, index) {
                      final project = state.items[index];
                      final extras = widget.cardExtras?.call(context, project);
                      return ListingGridTile(
                        listing: project,
                        index: index,
                        route: _market.details(project.id),
                        badge: (
                          label: project.category.shortLabel(l10n),
                          color: AppColors.shade.withValues(alpha: 0.55),
                        ),
                        cornerBadge: extras?.corner,
                        priceCaption: extras?.priceCaption,
                        photoOverlay: extras?.overlay,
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
