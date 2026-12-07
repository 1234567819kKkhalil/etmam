import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class SellerListingsState extends Equatable {
  const SellerListingsState({
    this.status = LoadStatus.loading,
    this.items = const [],
    this.kind,
    this.sort = SellerListingsSort.newest,
    this.page = 0,
    this.hasMore = false,
    this.loadingMore = false,
    this.total,
    this.errorMessage,
  });

  final LoadStatus status;
  final List<SellerListing> items;

  /// null = «الكل»، و[ListingKind.sold] = تاب «تم البيع».
  final ListingKind? kind;
  final SellerListingsSort sort;
  final int page;
  final bool hasMore;
  final bool loadingMore;

  /// «14 إعلان» (إذا السيرفر بعته).
  final int? total;
  final String? errorMessage;

  bool get isSoldTab => kind == ListingKind.sold;

  SellerListingsState copyWith({
    LoadStatus? status,
    List<SellerListing>? items,
    ListingKind? Function()? kind,
    SellerListingsSort? sort,
    int? page,
    bool? hasMore,
    bool? loadingMore,
    int? total,
    String? errorMessage,
  }) {
    return SellerListingsState(
      status: status ?? this.status,
      items: items ?? this.items,
      kind: kind == null ? this.kind : kind(),
      sort: sort ?? this.sort,
      page: page ?? this.page,
      hasMore: hasMore ?? this.hasMore,
      loadingMore: loadingMore ?? this.loadingMore,
      total: total ?? this.total,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, items, kind, sort, page, hasMore, loadingMore, total, errorMessage];
}

/// إعلانات البائع: الشبكة بالبروفايل (SP01، أول [perPage]) وصفحة «كل إعلانات البائع» (SP02).
/// شيبس النوع والترتيب بيرجّعوا لأول صفحة، والتمرير لتحت بيجيب الجاية.
class SellerListingsCubit extends Cubit<SellerListingsState> {
  SellerListingsCubit(this._repository, {required this.sellerId, this.perPage = 12, ListingKind? kind})
    : super(SellerListingsState(kind: kind));

  final SellerRepository _repository;
  final String sellerId;
  final int perPage;

  /// بيمنع ردّ طلب قديم يغطّي على طلب أحدث (لما يبدّل الشيبس بسرعة).
  int _generation = 0;

  SellerListingsQuery _query(int page) =>
      SellerListingsQuery(sellerId: sellerId, kind: state.kind, sort: state.sort, page: page, perPage: perPage);

  Future<void> load() async {
    final generation = ++_generation;
    emit(state.copyWith(status: LoadStatus.loading, items: const [], page: 0, hasMore: false, loadingMore: false));
    final result = await _repository.getListings(_query(1));
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(
          status: LoadStatus.ready,
          items: page.items,
          page: page.page,
          hasMore: page.hasMore,
          total: page.total,
        ),
      ),
    );
  }

  Future<void> selectKind(ListingKind? kind) async {
    if (kind == state.kind && state.status != LoadStatus.failure) return;
    emit(state.copyWith(kind: () => kind));
    await load();
  }

  Future<void> changeSort(SellerListingsSort sort) async {
    if (sort == state.sort) return;
    emit(state.copyWith(sort: sort));
    await load();
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore || state.status != LoadStatus.ready) return;
    final generation = _generation;
    emit(state.copyWith(loadingMore: true));
    final result = await _repository.getListings(_query(state.page + 1));
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(state.copyWith(loadingMore: false, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          page: page.page,
          hasMore: page.hasMore,
          loadingMore: false,
          total: page.total,
        ),
      ),
    );
  }
}
