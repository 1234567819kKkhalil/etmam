import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/domain/repositories/my_ads_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class MyAdsState extends Equatable {
  const MyAdsState({
    this.status = LoadStatus.loading,
    this.filter = MyAdsFilter.all,
    this.items = const [],
    this.counts = const {},
    this.errorMessage,
  });

  final LoadStatus status;
  final MyAdsFilter filter;
  final List<MyAd> items;
  final Map<MyAdsFilter, int> counts;
  final String? errorMessage;

  int count(MyAdsFilter filter) => counts[filter] ?? 0;

  MyAdsState copyWith({
    LoadStatus? status,
    MyAdsFilter? filter,
    List<MyAd>? items,
    Map<MyAdsFilter, int>? counts,
    String? errorMessage,
  }) {
    return MyAdsState(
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

/// DL03 / DL03-1 ← DL03-4 / DL04 · إعلاناتي: الفلاتر، وأزرار الكرت (مباع، إيقاف، تفعيل، حذف).
class MyAdsCubit extends Cubit<MyAdsState> {
  MyAdsCubit(this._repository) : super(const MyAdsState());

  final MyAdsRepository _repository;
  int _generation = 0;

  Future<void> load({bool silent = false}) async {
    final generation = ++_generation;
    if (!silent || state.items.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getMyAds(state.filter);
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

  Future<void> setFilter(MyAdsFilter filter) async {
    if (filter == state.filter) return;
    emit(state.copyWith(filter: filter, items: const []));
    await load();
  }

  Future<bool> setClosed(MyAd ad, {required bool closed}) => _run(_repository.setClosed(ad.id, closed: closed));

  Future<bool> setPaused(MyAd ad, {required bool paused}) => _run(_repository.setPaused(ad.id, paused: paused));

  Future<bool> republish(MyAd ad) => _run(_repository.republish(ad.id));

  Future<bool> delete(MyAd ad) async {
    // بيختفي فوراً، وإذا فشل بيرجع
    final before = state;
    emit(state.copyWith(items: state.items.where((item) => item.id != ad.id).toList()));
    final result = await _repository.delete(ad.id);
    final error = result.fold((failure) => failure.message, (_) => null);
    if (isClosed) return error == null;
    if (error != null) {
      emit(before.copyWith(errorMessage: error));
      return false;
    }
    await load(silent: true);
    return true;
  }

  /// بعد أي تعديل: الكرت ممكن ينتقل لفلتر تاني، فبنحدّث القائمة والعدّادات.
  Future<bool> _run(ResultFuture<MyAd> request) async {
    final result = await request;
    final error = result.fold((failure) => failure.message, (_) => null);
    if (isClosed) return error == null;
    if (error != null) {
      emit(state.copyWith(errorMessage: error));
      return false;
    }
    await load(silent: true);
    return true;
  }
}

/// DL03-6 ← DL03-13 · إدارة إعلان واحد من صفحة تفاصيله (البانر، المفتاح، والأزرار).
class MyAdCubit extends Cubit<MyAd> {
  MyAdCubit(this._repository, {required MyAd ad}) : super(ad);

  final MyAdsRepository _repository;
  String? errorMessage;

  Future<bool> setClosed({required bool closed}) => _run(_repository.setClosed(state.id, closed: closed));

  Future<bool> setPaused({required bool paused}) => _run(_repository.setPaused(state.id, paused: paused));

  Future<bool> republish() => _run(_repository.republish(state.id));

  Future<bool> delete() async {
    final result = await _repository.delete(state.id);
    errorMessage = result.fold((failure) => failure.message, (_) => null);
    return errorMessage == null;
  }

  Future<bool> _run(ResultFuture<MyAd> request) async {
    final result = await request;
    errorMessage = result.fold((failure) => failure.message, (_) => null);
    if (!isClosed) result.fold((_) {}, emit);
    return errorMessage == null;
  }
}
