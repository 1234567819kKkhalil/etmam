import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/domain/repositories/rentals_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class RentalsState extends Equatable {
  const RentalsState({
    this.filter = const RentalsFilter(),
    this.search = '',
    this.sort = ProjectSort.newest,
    this.status = LoadStatus.loading,
    this.items = const [],
    this.page = 0,
    this.hasMore = false,
    this.total,
    this.loadingMore = false,
    this.errorMessage,
  });

  final RentalsFilter filter;
  final String search;
  final ProjectSort sort;
  final LoadStatus status;
  final List<RentListing> items;
  final int page;
  final bool hasMore;
  final int? total;
  final bool loadingMore;
  final String? errorMessage;

  int get count => total ?? items.length;

  bool get isFirstLoad => status == LoadStatus.loading && items.isEmpty;

  RentalsState copyWith({
    RentalsFilter? filter,
    String? search,
    ProjectSort? sort,
    LoadStatus? status,
    List<RentListing>? items,
    int? page,
    bool? hasMore,
    int? total,
    bool? loadingMore,
    String? errorMessage,
  }) {
    return RentalsState(
      filter: filter ?? this.filter,
      search: search ?? this.search,
      sort: sort ?? this.sort,
      status: status ?? this.status,
      items: items ?? this.items,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      total: total ?? this.total,
      loadingMore: loadingMore ?? this.loadingMore,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [filter, search, sort, status, items, page, hasMore, total, loadingMore, errorMessage];
}

/// RL01 · كل الإيجارات: بحث، فلتر (RL02)، ترتيب، وصفحات.
class RentalsCubit extends Cubit<RentalsState> {
  RentalsCubit(this._repository) : super(const RentalsState());

  final RentalsRepository _repository;

  /// رقم آخر طلب: ردّ قديم ما بيغطّي على الجديد.
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getRentals(_query());
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (page) => emit(
        RentalsState(
          filter: state.filter,
          search: state.search,
          sort: state.sort,
          status: LoadStatus.ready,
          items: page.items,
          page: page.page,
          hasMore: page.hasMore,
          total: page.total,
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

  Future<void> applyFilter(RentalsFilter filter) {
    if (filter == state.filter) return Future.value();
    emit(state.copyWith(filter: filter));
    return load();
  }

  Future<void> sortBy(ProjectSort sort) {
    if (sort == state.sort) return Future.value();
    emit(state.copyWith(sort: sort));
    return load();
  }

  Future<void> reset() {
    emit(state.copyWith(filter: const RentalsFilter(), search: ''));
    return load();
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore || state.status != LoadStatus.ready) return;
    final request = _request;
    emit(state.copyWith(loadingMore: true));
    final result = await _repository.getRentals(_query().copyWith(page: state.page + 1));
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(state.copyWith(loadingMore: false, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          page: page.page,
          hasMore: page.hasMore,
          total: page.total,
          loadingMore: false,
        ),
      ),
    );
  }

  RentalsQuery _query() => RentalsQuery(filter: state.filter, search: state.search, sort: state.sort);
}
