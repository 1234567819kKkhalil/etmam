import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/failures.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/trade_segment.dart';
import 'package:etmam/features/agencies/domain/repositories/agencies_repository.dart';
import 'package:etmam/features/agencies/presentation/cubit/agencies_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';

/// VD01 / VD02 / VD03 · الوكالات والتوزيع: ثلاث تبويبات، بحث مشترك، فلتر لكل تبويب، وصفحات.
class AgenciesCubit extends Cubit<AgenciesState> {
  AgenciesCubit(this._repository, {TradeSegment initialSegment = TradeSegment.agencies})
    : super(AgenciesState(segment: initialSegment));

  final AgenciesRepository _repository;

  /// رقم آخر طلب لكل تبويب: ردّ قديم ما بيغطّي على الجديد.
  final Map<TradeSegment, int> _requests = {};

  /// بيحمّل التبويبات الثلاثة مع بعض (التبديل بينهم فوري).
  Future<void> load() => Future.wait([for (final segment in TradeSegment.values) _reload(segment)]);

  Future<void> reload(TradeSegment segment) => _reload(segment);

  void selectSegment(TradeSegment segment) {
    if (segment == state.segment) return;
    emit(state.copyWith(segment: segment));
  }

  Future<void> search(String term) {
    final value = term.trim();
    if (value == state.search) return Future.value();
    emit(state.copyWith(search: value));
    return load();
  }

  /// «عرض الوكالات / الموزعين / المنتجات» بنافذة الفلترة.
  Future<void> applyFilter(TradeSegment segment, TradeFilter filter) {
    if (filter == state.filterOf(segment)) return Future.value();
    emit(state.copyWith(filters: {...state.filters, segment: filter}));
    return _reload(segment);
  }

  /// «مسح الفلتر» لما ما يطلع إشي: بيمسح البحث وفلتر التبويب.
  Future<void> reset(TradeSegment segment) {
    final hadSearch = state.search.isNotEmpty;
    emit(state.copyWith(search: '', filters: {...state.filters}..remove(segment)));
    return hadSearch ? load() : _reload(segment);
  }

  /// القلب على الكرت (محلي لحد ما يجهز API المفضلة).
  void toggleSaved(String id) {
    final saved = {...state.saved};
    if (!saved.remove(id)) saved.add(id);
    emit(state.copyWith(saved: saved));
  }

  Future<void> loadMore() async {
    final segment = state.segment;
    final list = state.listOf(segment);
    if (!list.hasMore || list.loadingMore || list.status != LoadStatus.ready) return;
    final request = _next(segment);
    switch (segment) {
      case TradeSegment.agencies:
        emit(state.copyWith(agencies: state.agencies.copyWith(loadingMore: true)));
        final result = await _repository.getAgencies(_query(segment).copyWith(page: list.page + 1));
        if (_stale(segment, request)) return;
        emit(state.copyWith(agencies: _appended(state.agencies, result)));
      case TradeSegment.distributors:
        emit(state.copyWith(distributors: state.distributors.copyWith(loadingMore: true)));
        final result = await _repository.getDistributors(_query(segment).copyWith(page: list.page + 1));
        if (_stale(segment, request)) return;
        emit(state.copyWith(distributors: _appended(state.distributors, result)));
      case TradeSegment.products:
        emit(state.copyWith(products: state.products.copyWith(loadingMore: true)));
        final result = await _repository.getProducts(_query(segment).copyWith(page: list.page + 1));
        if (_stale(segment, request)) return;
        emit(state.copyWith(products: _appended(state.products, result)));
    }
  }

  Future<void> _reload(TradeSegment segment) async {
    final request = _next(segment);
    final query = _query(segment);
    switch (segment) {
      case TradeSegment.agencies:
        emit(state.copyWith(agencies: state.agencies.copyWith(status: LoadStatus.loading)));
        final result = await _repository.getAgencies(query);
        if (_stale(segment, request)) return;
        emit(state.copyWith(agencies: _fresh(state.agencies, result)));
      case TradeSegment.distributors:
        emit(state.copyWith(distributors: state.distributors.copyWith(status: LoadStatus.loading)));
        final result = await _repository.getDistributors(query);
        if (_stale(segment, request)) return;
        emit(state.copyWith(distributors: _fresh(state.distributors, result)));
      case TradeSegment.products:
        emit(state.copyWith(products: state.products.copyWith(status: LoadStatus.loading)));
        final result = await _repository.getProducts(query);
        if (_stale(segment, request)) return;
        emit(state.copyWith(products: _fresh(state.products, result)));
    }
  }

  static TradeList<T> _fresh<T>(TradeList<T> previous, Either<Failure, Paginated<T>> result) => result.fold(
    (failure) => TradeList<T>(status: LoadStatus.failure, items: previous.items, errorMessage: failure.message),
    (page) => TradeList<T>(
      status: LoadStatus.ready,
      items: page.items,
      page: page.page,
      hasMore: page.hasMore,
      total: page.total,
    ),
  );

  static TradeList<T> _appended<T>(TradeList<T> current, Either<Failure, Paginated<T>> result) => result.fold(
    (failure) => current.copyWith(loadingMore: false, errorMessage: failure.message),
    (page) => current.copyWith(
      items: [...current.items, ...page.items],
      page: page.page,
      hasMore: page.hasMore,
      total: page.total,
      loadingMore: false,
    ),
  );

  bool _stale(TradeSegment segment, int request) => isClosed || request != _requests[segment];

  int _next(TradeSegment segment) => _requests[segment] = (_requests[segment] ?? 0) + 1;

  TradeQuery _query(TradeSegment segment) => TradeQuery(filter: state.filterOf(segment), search: state.search);
}
