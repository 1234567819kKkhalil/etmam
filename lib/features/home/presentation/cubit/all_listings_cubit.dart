import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/home/domain/repositories/home_repository.dart';
import 'package:etmam/features/home/presentation/cubit/all_listings_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// «عرض كل المشاريع» (من الرئيسية): نفس فلاتر «كل المشاريع» بس بكل الصفحات.
class AllListingsCubit extends Cubit<AllListingsState> {
  AllListingsCubit(this._repository, SessionManager session, {ListingKind? initialKind})
    : super(AllListingsState(country: session.country, kind: initialKind));

  final HomeRepository _repository;

  static const int _perPage = 10;

  /// رقم آخر طلب: ردّ فلتر قديم ما بيغطّي على الجديد.
  int _request = 0;

  Future<void> load() async {
    final request = ++_request;
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getListings(_query(page: 1));
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (page) =>
          emit(state.copyWith(status: LoadStatus.ready, items: page.items, page: page.page, hasMore: page.hasMore)),
    );
  }

  /// الضغط على نفس الشيب مرة تانية بيرجع «الكل».
  Future<void> selectKind(ListingKind? kind) {
    final next = kind == state.kind ? null : kind;
    emit(state.copyWith(kind: () => next, items: const []));
    return load();
  }

  Future<void> setPriceCap(PriceCap? cap) {
    if (cap == state.priceCap) return Future.value();
    emit(state.copyWith(priceCap: () => cap, items: const []));
    return load();
  }

  Future<void> clearFilters() {
    emit(state.copyWith(kind: () => null, priceCap: () => null, items: const []));
    return load();
  }

  Future<void> loadMore() async {
    if (!state.hasMore || state.loadingMore || state.status != LoadStatus.ready) return;
    final request = _request;
    emit(state.copyWith(loadingMore: true));
    final result = await _repository.getListings(_query(page: state.page + 1));
    if (isClosed || request != _request) return;
    result.fold(
      (failure) => emit(state.copyWith(loadingMore: false, errorMessage: failure.message)),
      (page) => emit(
        state.copyWith(
          items: [...state.items, ...page.items],
          page: page.page,
          hasMore: page.hasMore,
          loadingMore: false,
        ),
      ),
    );
  }

  ListingsQuery _query({required int page}) =>
      ListingsQuery(country: state.country, kind: state.kind, maxPrice: state.priceCap, page: page, perPage: _perPage);
}
