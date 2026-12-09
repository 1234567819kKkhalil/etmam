import 'dart:async';

import 'package:etmam/core/extensions/context_extensions.dart';
import 'package:etmam/core/router/app_routes.dart';
import 'package:etmam/core/theme/app_colors.dart';
import 'package:etmam/features/agencies/presentation/trade_actions.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_list_view.dart';
import 'package:etmam/features/agencies/presentation/widgets/trade_widgets.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/presentation/cubit/factories_cubit.dart';
import 'package:etmam/features/industries/presentation/widgets/factory_card.dart';
import 'package:etmam/features/industries/presentation/widgets/industries_sheets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

/// SI01 · الصناعات والمنتجات السعودية.
class IndustriesPage extends StatefulWidget {
  const IndustriesPage({super.key});

  @override
  State<IndustriesPage> createState() => _IndustriesPageState();
}

class _IndustriesPageState extends State<IndustriesPage> {
  final _search = TextEditingController();
  Timer? _debounce;

  FactoriesCubit get _cubit => context.read<FactoriesCubit>();

  @override
  void dispose() {
    _debounce?.cancel();
    _search.dispose();
    super.dispose();
  }

  /// البحث بيستنّى 350ms بعد آخر حرف.
  void _onSearch(String term) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => _cubit.search(term));
  }

  Future<void> _openFilter() async {
    final result = await showFactoriesFilterSheet(context, filter: _cubit.state.filter);
    if (result != null) await _cubit.applyFilter(result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.surfaceSoft,
        body: BlocBuilder<FactoriesCubit, FactoriesState>(
          builder: (context, state) {
            final list = state.factories;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TradeHeader(title: l10n.industryTitle, subtitle: l10n.industrySubtitle),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: TradeSearchRow(
                    controller: _search,
                    hint: l10n.industrySearchHint,
                    onChanged: _onSearch,
                    onFilterTap: _openFilter,
                    filterActive: state.filter.isActive,
                  ),
                ),
                Expanded(
                  child: TradeListView<SaudiFactory>(
                    list: list,
                    header: [
                      const TradeChannelNote(),
                      const SizedBox(height: 14),
                      TradeResultsRow(
                        count: list.count,
                        label: l10n.industryFactoriesCount(list.count),
                        loading: list.isInitialLoading,
                        accentLabel: true,
                      ),
                    ],
                    idOf: (factory) => factory.id,
                    itemBuilder: (context, factory) => FactoryCard(
                      factory: factory,
                      saved: state.saved.contains(factory.id),
                      onSave: () => _cubit.toggleSaved(factory.id),
                      onOpen: () => context.push(AppRoutes.saudiFactoryDetails(factory.id), extra: factory),
                      onContact: () => TradeActions.chat(context, factory.seller),
                    ),
                    onRetry: _cubit.load,
                    onLoadMore: _cubit.loadMore,
                    onClearFilter: () {
                      _search.clear();
                      unawaited(_cubit.reset());
                    },
                    emptyTitle: l10n.industryEmptyTitle,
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
