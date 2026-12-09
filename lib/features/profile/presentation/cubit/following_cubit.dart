import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class FollowingState extends Equatable {
  const FollowingState({
    this.status = LoadStatus.loading,
    this.sort = FollowingSort.newest,
    this.query = '',
    this.sellers = const [],
    this.total = 0,
    this.errorMessage,
  });

  final LoadStatus status;
  final FollowingSort sort;
  final String query;
  final List<FollowedSeller> sellers;

  /// «بتتابع 6 بائعين» (كل المتابَعين، مش نتيجة البحث).
  final int total;
  final String? errorMessage;

  bool get isSearching => query.trim().isNotEmpty;

  FollowingState copyWith({
    LoadStatus? status,
    FollowingSort? sort,
    String? query,
    List<FollowedSeller>? sellers,
    int? total,
    String? errorMessage,
  }) {
    return FollowingState(
      status: status ?? this.status,
      sort: sort ?? this.sort,
      query: query ?? this.query,
      sellers: sellers ?? this.sellers,
      total: total ?? this.total,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, sort, query, sellers, total, errorMessage];
}

/// اللي انلغت متابعته، عشان «تراجع» (FO04) يرجّعه بنفس مكانه.
typedef UnfollowedSeller = ({FollowedSeller seller, int index});

/// FO01–FO04 · المتابَعين: البحث، الترتيب، إلغاء المتابعة (مع تراجع)، و«وقّف الإشعارات بس».
class FollowingCubit extends Cubit<FollowingState> {
  FollowingCubit(this._repository, {this.searchDelay = const Duration(milliseconds: 350)})
    : super(const FollowingState());

  final SellerRepository _repository;
  final Duration searchDelay;
  Timer? _debounce;

  /// بيمنع ردّ قديم يغطّي على أحدث (لما يبدّل الترتيب أو يكتب بسرعة).
  int _generation = 0;

  Future<void> load({bool silent = false}) async {
    final generation = ++_generation;
    if (!silent || state.sellers.isEmpty) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getFollowing(sort: state.sort, query: state.query);
    if (isClosed || generation != _generation) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: state.sellers.isEmpty ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (sellers) => emit(
        state.copyWith(
          status: LoadStatus.ready,
          sellers: sellers,
          // البحث بيرجّع جزء، فالعدد الكلي بيضل من آخر تحميل بدون بحث
          total: state.isSearching ? state.total : sellers.length,
        ),
      ),
    );
  }

  Future<void> setSort(FollowingSort sort) async {
    if (sort == state.sort) return;
    emit(state.copyWith(sort: sort));
    await load(silent: true);
  }

  void search(String query) {
    emit(state.copyWith(query: query));
    _debounce?.cancel();
    _debounce = Timer(searchDelay, () => unawaited(load(silent: true)));
  }

  /// FO02 ← FO04: بيختفي من القائمة فوراً. بيرجع البائع ومكانه للتراجع، أو null إذا فشل (وبيرجع مكانه).
  Future<UnfollowedSeller?> unfollow(FollowedSeller seller) async {
    final index = state.sellers.indexWhere((item) => item.id == seller.id);
    if (index < 0) return null;
    final before = state;
    emit(
      state.copyWith(
        sellers: [...state.sellers]..removeAt(index),
        total: (state.total - 1).clamp(0, state.total),
      ),
    );
    final result = await _repository.setFollowing(seller.id, following: false);
    final error = result.fold((failure) => failure.message, (_) => null);
    if (error != null) {
      if (!isClosed) emit(before.copyWith(errorMessage: error));
      return null;
    }
    return (seller: seller, index: index);
  }

  /// «تراجع» من التوست: بيرجع لنفس مكانه.
  Future<bool> undoUnfollow(UnfollowedSeller removed) async {
    final sellers = [...state.sellers]..insert(removed.index.clamp(0, state.sellers.length), removed.seller);
    emit(state.copyWith(sellers: sellers, total: state.total + 1));
    final result = await _repository.setFollowing(removed.seller.id, following: true);
    final error = result.fold((failure) => failure.message, (_) => null);
    if (error != null && !isClosed) {
      emit(
        state.copyWith(
          sellers: state.sellers.where((item) => item.id != removed.seller.id).toList(),
          total: state.total - 1,
          errorMessage: error,
        ),
      );
    }
    return error == null;
  }

  /// FO02 · «بدل الإلغاء: وقّف الإشعارات بس».
  Future<bool> setNotifications(FollowedSeller seller, {required bool enabled}) async {
    _replace(seller.copyWith(notificationsOn: enabled));
    final result = await _repository.setFollowNotifications(seller.id, enabled: enabled);
    final error = result.fold((failure) => failure.message, (_) => null);
    if (error != null && !isClosed) {
      _replace(seller);
      emit(state.copyWith(errorMessage: error));
    }
    return error == null;
  }

  void _replace(FollowedSeller seller) {
    if (isClosed) return;
    emit(
      state.copyWith(
        sellers: [
          for (final item in state.sellers)
            if (item.id == seller.id) seller else item,
        ],
      ),
    );
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
