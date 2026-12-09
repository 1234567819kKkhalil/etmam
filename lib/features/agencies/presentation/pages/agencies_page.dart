import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_segment.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_cubit.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_state.dart';
import 'package:etmam/features/agencies/presentation/trade_actions.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_cards.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_list_view.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_sheets.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// VD01 / VD02 / VD03 · الوكالات والتوزيع.
/// التبويبات الثلاثة بصفحات (بتقدر تسحب بينهم)، وكل وحدة بتحفظ مكان السكرول تبعها.
class AgenciesPage extends StatefulWidget {
  const AgenciesPage({super.key});

  @override
  State<AgenciesPage> createState() => _AgenciesPageState();
}

class _AgenciesPageState extends State<AgenciesPage> {
  late final _pages = PageController(initialPage: context.read<AgenciesCubit>().state.segment.index);
  final _search = TextEditingController();
  Timer? _debounce;

  AgenciesCubit get _cubit => context.read<AgenciesCubit>();

  @override
  void dispose() {
    _debounce?.cancel();
    _pages.dispose();
    _search.dispose();
    super.dispose();
  }

  void _selectSegment(TradeSegment segment) {
    _cubit.selectSegment(segment);
    _pages.animateToPage(segment.index, duration: const Duration(milliseconds: 320), curve: Curves.easeOutCubic);
  }

  /// البحث بيستنّى 350ms بعد آخر حرف.
  void _onSearch(String term) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => _cubit.search(term));
  }

  Future<void> _openFilter() async {
    final segment = _cubit.state.segment;
    final result = await showTradeFilterSheet(context, segment: segment, filter: _cubit.state.filterOf(segment));
    if (result != null) await _cubit.applyFilter(segment, result);
  }

  void _clearFilter(TradeSegment segment) {
    _search.clear();
    unawaited(_cubit.reset(segment));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: BlocBuilder<AgenciesCubit, AgenciesState>(
          builder: (context, state) {
            final segment = state.segment;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TradeHeader(title: l10n.tradeTitle, subtitle: l10n.tradeSubtitle),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Column(
                    children: [
                      TradeTabs<TradeSegment>(
                        tabs: {
                          TradeSegment.agencies: l10n.tradeTabAgencies,
                          TradeSegment.distributors: l10n.tradeTabDistributors,
                          TradeSegment.products: l10n.tradeTabProducts,
                        },
                        selected: segment,
                        onChanged: _selectSegment,
                      ),
                      const SizedBox(height: 14),
                      TradeSearchRow(
                        controller: _search,
                        hint: switch (segment) {
                          TradeSegment.agencies => l10n.tradeSearchAgencies,
                          TradeSegment.distributors => l10n.tradeSearchDistributors,
                          TradeSegment.products => l10n.tradeSearchProducts,
                        },
                        onChanged: _onSearch,
                        onFilterTap: _openFilter,
                        filterActive: state.filterOf(segment).isActive,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _pages,
                    onPageChanged: (index) => _cubit.selectSegment(TradeSegment.values[index]),
                    children: [
                      _list<Agency>(
                        segment: TradeSegment.agencies,
                        list: state.agencies,
                        countLabel: l10n.tradeAgenciesCount(state.agencies.count),
                        idOf: (agency) => agency.id,
                        builder: (context, agency) => AgencyCard(
                          agency: agency,
                          saved: state.saved.contains(agency.id),
                          onSave: () => _cubit.toggleSaved(agency.id),
                          onOpen: () => context.push(AppRoutes.agencyDetails(agency.id), extra: agency),
                          onContact: () => TradeActions.chat(context, agency.seller),
                        ),
                      ),
                      _list<Distributor>(
                        segment: TradeSegment.distributors,
                        list: state.distributors,
                        countLabel: l10n.tradeDistributorsCount(state.distributors.count),
                        idOf: (distributor) => distributor.id,
                        builder: (context, distributor) => DistributorCard(
                          distributor: distributor,
                          saved: state.saved.contains(distributor.id),
                          onSave: () => _cubit.toggleSaved(distributor.id),
                          onOpen: () => context.push(AppRoutes.distributorDetails(distributor.id), extra: distributor),
                          onContact: () => TradeActions.chat(context, distributor.seller),
                        ),
                      ),
                      _list<WholesaleProduct>(
                        segment: TradeSegment.products,
                        list: state.products,
                        countLabel: l10n.tradeProductsCount(state.products.count),
                        idOf: (product) => product.id,
                        skeletonHeight: 360,
                        builder: (context, product) => WholesaleProductCard(
                          product: product,
                          saved: state.saved.contains(product.id),
                          onSave: () => _cubit.toggleSaved(product.id),
                          onOpen: () => context.push(AppRoutes.wholesaleProductDetails(product.id), extra: product),
                          onContact: () => TradeActions.chat(context, product.seller),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _list<T>({
    required TradeSegment segment,
    required TradeList<T> list,
    required String countLabel,
    required String Function(T item) idOf,
    required Widget Function(BuildContext context, T item) builder,
    double skeletonHeight = 330,
  }) {
    final l10n = context.l10n;
    return TradeListView<T>(
      key: PageStorageKey(segment),
      list: list,
      header: [TradeResultsRow(count: list.count, label: countLabel, loading: list.isInitialLoading)],
      itemBuilder: builder,
      idOf: idOf,
      onRetry: () => _cubit.reload(segment),
      onLoadMore: _cubit.loadMore,
      onClearFilter: () => _clearFilter(segment),
      emptyTitle: l10n.tradeEmptyTitle,
      skeletonHeight: skeletonHeight,
    );
  }
}
