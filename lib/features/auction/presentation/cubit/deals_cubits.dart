import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/domain/repositories/deals_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// تابات «صفقاتي» بالترتيب من اليمين: مساوماتي، طلبات المساومة، إعلاناتي.
/// [business] = «إعلانات الوكالة / الموزّع / المصنع» (DL00)، أول تاب للحسابات التجارية بس.
enum DealsTab { business, myBids, received, myAds }

final class DealsState extends Equatable {
  const DealsState({this.tab = DealsTab.myBids, this.summary});

  final DealsTab tab;

  /// null = لسا ما وصلت الأرقام.
  final DealsSummary? summary;

  DealsState copyWith({DealsTab? tab, DealsSummary? summary}) =>
      DealsState(tab: tab ?? this.tab, summary: summary ?? this.summary);

  @override
  List<Object?> get props => [tab, summary];
}

/// DL01 / DL02 / DL03 · الهيدر والأرقام والتابات.
class DealsCubit extends Cubit<DealsState> {
  DealsCubit(this._repository, {DealsTab initialTab = DealsTab.myBids}) : super(DealsState(tab: initialTab));

  final DealsRepository _repository;

  Future<void> loadSummary() async {
    final result = await _repository.getSummary();
    if (isClosed) return;
    result.fold((_) {}, (summary) => emit(state.copyWith(summary: summary)));
  }

  void selectTab(DealsTab tab) => emit(state.copyWith(tab: tab));
}

final class PhasedState<T> extends Equatable {
  const PhasedState({
    this.status = LoadStatus.loading,
    this.phase = DealsPhase.live,
    this.live = const [],
    this.ended = const [],
    this.errorMessage,
  });

  final LoadStatus status;
  final DealsPhase phase;
  final List<T> live;
  final List<T> ended;
  final String? errorMessage;

  List<T> get items => phase == DealsPhase.live ? live : ended;

  PhasedState<T> copyWith({
    LoadStatus? status,
    DealsPhase? phase,
    List<T>? live,
    List<T>? ended,
    String? errorMessage,
  }) {
    return PhasedState<T>(
      status: status ?? this.status,
      phase: phase ?? this.phase,
      live: live ?? this.live,
      ended: ended ?? this.ended,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, phase, live, ended, errorMessage];
}

/// قائمة فيها «شغّالة (4) / منتهية (2)»: بتجيب الاتنين مع بعض عشان العدّادات.
abstract class PhasedListCubit<T> extends Cubit<PhasedState<T>> {
  PhasedListCubit() : super(PhasedState<T>());

  ResultFuture<List<T>> fetch(DealsPhase phase);

  Future<void> load({bool silent = false}) async {
    if (!silent || (state.live.isEmpty && state.ended.isEmpty)) emit(state.copyWith(status: LoadStatus.loading));
    final (live, ended) = await (fetch(DealsPhase.live), fetch(DealsPhase.ended)).wait;
    if (isClosed) return;
    final error = live.fold((failure) => failure.message, (_) => null) ?? ended.fold((failure) => failure.message, (_) => null);
    if (error != null) {
      emit(state.copyWith(status: LoadStatus.failure, errorMessage: error));
      return;
    }
    emit(
      state.copyWith(
        status: LoadStatus.ready,
        live: live.getOrElse((_) => const []),
        ended: ended.getOrElse((_) => const []),
      ),
    );
  }

  void selectPhase(DealsPhase phase) => emit(state.copyWith(phase: phase));
}

/// DL01 / DL01B · مساوماتي.
class MyBidsCubit extends PhasedListCubit<MyBid> {
  MyBidsCubit(this._repository);

  final DealsRepository _repository;

  @override
  ResultFuture<List<MyBid>> fetch(DealsPhase phase) => _repository.getMyBids(phase);
}

/// DL02 / DL02B · طلبات المساومة (مزاداتي).
class MyAuctionsCubit extends PhasedListCubit<MyAuction> {
  MyAuctionsCubit(this._repository);

  final DealsRepository _repository;

  @override
  ResultFuture<List<MyAuction>> fetch(DealsPhase phase) => _repository.getMyAuctions(phase);
}

final class DealDetailsState<T> extends Equatable {
  const DealDetailsState({this.status = LoadStatus.loading, this.data, this.errorMessage});

  final LoadStatus status;
  final T? data;
  final String? errorMessage;

  DealDetailsState<T> copyWith({LoadStatus? status, T? data, String? errorMessage}) =>
      DealDetailsState<T>(status: status ?? this.status, data: data ?? this.data, errorMessage: errorMessage);

  @override
  List<Object?> get props => [status, data, errorMessage];
}

/// DL01-5 · تفاصيل سومي.
class MyBidDetailsCubit extends Cubit<DealDetailsState<MyBidDetails>> {
  MyBidDetailsCubit(this._repository, {required this.auctionId}) : super(const DealDetailsState());

  final DealsRepository _repository;
  final String auctionId;

  Future<void> load({bool silent = false}) async {
    if (!silent || state.data == null) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getMyBidDetails(auctionId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (details) => emit(state.copyWith(status: LoadStatus.ready, data: details)),
    );
  }
}

/// DL02C ← DL02C-6 · «شوف السومات»: قبول أعلى سوم، تمديد، وإنهاء.
class AuctionBidsCubit extends Cubit<DealDetailsState<AuctionBids>> {
  AuctionBidsCubit(this._repository, {required this.auctionId}) : super(const DealDetailsState());

  final DealsRepository _repository;
  final String auctionId;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getAuctionBids(auctionId);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (bids) => emit(state.copyWith(status: LoadStatus.ready, data: bids)),
    );
  }

  /// null إذا فشل (والرسالة بـ errorMessage).
  Future<AcceptedBid?> accept(DealBid bid) async {
    final result = await _repository.acceptBid(auctionId, bid.id);
    return result.fold<AcceptedBid?>(
      (failure) {
        if (!isClosed) emit(state.copyWith(errorMessage: failure.message));
        return null;
      },
      (accepted) => accepted,
    );
  }

  Future<bool> extend(DateTime endsAt) async {
    final result = await _repository.extendAuction(auctionId, endsAt);
    return result.fold<bool>(
      (failure) {
        if (!isClosed) emit(state.copyWith(errorMessage: failure.message));
        return false;
      },
      (auction) {
        final data = state.data;
        if (data != null && !isClosed) emit(state.copyWith(data: data.copyWith(auction: auction)));
        return true;
      },
    );
  }

  Future<bool> end() async {
    final result = await _repository.endAuction(auctionId);
    return result.fold<bool>(
      (failure) {
        if (!isClosed) emit(state.copyWith(errorMessage: failure.message));
        return false;
      },
      (_) => true,
    );
  }
}
