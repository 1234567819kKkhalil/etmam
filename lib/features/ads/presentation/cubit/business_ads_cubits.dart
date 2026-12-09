import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/repositories/business_ads_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class BusinessAdsState extends Equatable {
  const BusinessAdsState({
    this.status = LoadStatus.loading,
    this.filter = BusinessAdStatus.active,
    this.items = const [],
    this.counts = const {},
    this.errorMessage,
  });

  final LoadStatus status;

  /// «نشطة (1)» / «موقوفة (1)».
  final BusinessAdStatus filter;
  final List<BusinessAd> items;
  final Map<BusinessAdStatus, int> counts;
  final String? errorMessage;

  int count(BusinessAdStatus status) => counts[status] ?? 0;

  BusinessAdsState copyWith({
    LoadStatus? status,
    BusinessAdStatus? filter,
    List<BusinessAd>? items,
    Map<BusinessAdStatus, int>? counts,
    String? errorMessage,
  }) {
    return BusinessAdsState(
      status: status ?? this.status,
      filter: filter ?? this.filter,
      items: items ?? this.items,
      counts: counts ?? this.counts,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, filter, items, counts, errorMessage];
}

/// DL00 · «إعلانات الوكالة / الموزّع / المصنع»: الفلترين والكروت.
class MyBusinessAdsCubit extends Cubit<BusinessAdsState> {
  MyBusinessAdsCubit(this._repository) : super(const BusinessAdsState());

  final BusinessAdsRepository _repository;
  int _generation = 0;

  Future<void> load({bool silent = false}) async {
    final generation = ++_generation;
    if (!silent || state.items.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getMyBusinessAds(state.filter);
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: state.items.isEmpty ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (page) => emit(state.copyWith(status: LoadStatus.ready, items: page.items, counts: page.counts)),
    );
  }

  Future<void> setFilter(BusinessAdStatus filter) async {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter, items: const []));
    await load();
  }
}

/// DL00-1 · صاحب الإعلان فاتح إعلانه: المفتاح، «توقيف»، و«حذف».
class BusinessAdCubit extends Cubit<BusinessAd> {
  BusinessAdCubit(this._repository, {required BusinessAd ad}) : super(ad);

  final BusinessAdsRepository _repository;
  String? errorMessage;

  Future<bool> setPaused({required bool paused}) => _run(_repository.setPaused(state.id, paused: paused));

  Future<bool> delete() async {
    final result = await _repository.delete(state.id);
    errorMessage = result.fold((failure) => failure.message, (_) => null);
    return errorMessage == null;
  }

  Future<bool> _run(ResultFuture<BusinessAd> request) async {
    final result = await request;
    errorMessage = result.fold((failure) => failure.message, (_) => null);
    if (!isClosed) result.fold((_) {}, emit);
    return errorMessage == null;
  }
}
