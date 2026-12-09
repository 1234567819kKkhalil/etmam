import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_state.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';
import 'package:etmam/features/industries/domain/repositories/industries_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class FactoriesState extends Equatable {
  const FactoriesState({
    this.factories = const TradeList<SaudiFactory>(),
    this.filter = const FactoriesFilter(),
    this.search = '',
    this.saved = const {},
  });

  final TradeList<SaudiFactory> factories;
  final FactoriesFilter filter;
  final String search;

  /// القلب على الكرت.
  final Set<String> saved;

  FactoriesState copyWith({
    TradeList<SaudiFactory>? factories,
    FactoriesFilter? filter,
    String? search,
    Set<String>? saved,
  }) {
    return FactoriesState(
      factories: factories ?? this.factories,
      filter: filter ?? this.filter,
      search: search ?? this.search,
      saved: saved ?? this.saved,
    );
  }

  @override
  List<Object?> get props => [factories, filter, search, saved];
}

/// SI01 · الصناعات والمنتجات السعودية: بحث، فلتر (المدينة ونوع الصناعة)، وصفحات.
class FactoriesCubit extends Cubit<FactoriesState> {
  FactoriesCubit(this._repository) : super(const FactoriesState());

  final IndustriesRepository _repository;

  /// رقم آخر طلب: ردّ قديم ما بيغطّي على الجديد.
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    emit(state.copyWith(factories: state.factories.copyWith(status: LoadStatus.loading)));
    final result = await _repository.getFactories(_query());
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          factories: TradeList<SaudiFactory>(
            status: LoadStatus.failure,
            items: state.factories.items,
            errorMessage: failure.message,
          ),
        ),
      ),
      (page) => emit(
        state.copyWith(
          factories: TradeList<SaudiFactory>(
            status: LoadStatus.ready,
            items: page.items,
            page: page.page,
            hasMore: page.hasMore,
            total: page.total,
          ),
        ),
      ),
    );
  }

  Future<void> search(String term) {
    final value = term.trim();
    if (value == state.search) return Future.value();
    emit(state.copyWith(search: value));
    return load();
  }

  /// «عرض المصانع» بنافذة الفلترة.
  Future<void> applyFilter(FactoriesFilter filter) {
    if (filter == state.filter) return Future.value();
    emit(state.copyWith(filter: filter));
    return load();
  }

  /// «مسح الفلتر» لما ما يطلع إشي.
  Future<void> reset() {
    emit(state.copyWith(search: '', filter: const FactoriesFilter()));
    return load();
  }

  void toggleSaved(String id) {
    final saved = {...state.saved};
    if (!saved.remove(id)) saved.add(id);
    emit(state.copyWith(saved: saved));
  }

  Future<void> loadMore() async {
    final list = state.factories;
    if (!list.hasMore || list.loadingMore || list.status != LoadStatus.ready) return;
    final request = ++_request;
    emit(state.copyWith(factories: list.copyWith(loadingMore: true)));
    final result = await _repository.getFactories(_query().copyWith(page: list.page + 1));
    if (isClosed || request != _request) return;
    final current = state.factories;
    result.fold(
      (failure) => emit(state.copyWith(factories: current.copyWith(loadingMore: false, errorMessage: failure.message))),
      (page) => emit(
        state.copyWith(
          factories: current.copyWith(
            items: [...current.items, ...page.items],
            page: page.page,
            hasMore: page.hasMore,
            total: page.total,
            loadingMore: false,
          ),
        ),
      ),
    );
  }

  FactoriesQuery _query() => FactoriesQuery(filter: state.filter, search: state.search);
}
