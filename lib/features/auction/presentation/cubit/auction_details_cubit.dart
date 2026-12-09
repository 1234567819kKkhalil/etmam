import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/domain/repositories/auctions_repository.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class AuctionDetailsState extends Equatable {
  const AuctionDetailsState({
    this.status = LoadStatus.loading,
    this.preview,
    this.details,
    this.favorite = false,
    this.errorMessage,
  });

  final LoadStatus status;

  /// الكرت اللي انضغط (الصورة بتطير فوراً لحد ما توصل التفاصيل).
  final SaleProject? preview;
  final AuctionDetails? details;
  final bool favorite;
  final String? errorMessage;

  AuctionDetailsState copyWith({LoadStatus? status, AuctionDetails? details, bool? favorite, String? errorMessage}) {
    return AuctionDetailsState(
      status: status ?? this.status,
      preview: preview,
      details: details ?? this.details,
      favorite: favorite ?? this.favorite,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, preview, details, favorite, errorMessage];
}

/// SD01–SD31 · تفاصيل السوم: نفس صفحة المشروع + كرت السوم و«قدّم سومك».
class AuctionDetailsCubit extends Cubit<AuctionDetailsState> {
  AuctionDetailsCubit(this._repository, {required this.id, SaleProject? preview})
    : super(AuctionDetailsState(preview: preview));

  final AuctionsRepository _repository;
  final String id;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getAuction(id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (details) => emit(
        state.copyWith(status: LoadStatus.ready, details: details, favorite: details.project.favorite),
      ),
    );
  }

  /// بعد «تأكيد السوم»: السجل والسوم الحالي بيتحدّثوا بدون ما نحمّل الصفحة من جديد.
  void bidPlaced(AuctionInfo auction) {
    final details = state.details;
    if (details != null) emit(state.copyWith(details: details.withAuction(auction)));
  }

  /// القلب بيتغيّر فوراً، وإذا فشل الطلب بيرجع زي ما كان. بترجع false إذا فشل.
  Future<bool> toggleFavorite() async {
    final favorite = !state.favorite;
    emit(state.copyWith(favorite: favorite));
    final result = await _repository.setFavorite(id, favorite: favorite);
    final failure = result.fold((failure) => failure, (_) => null);
    if (failure == null || isClosed) return failure == null;
    emit(state.copyWith(favorite: !favorite, errorMessage: failure.message));
    return false;
  }

  Future<bool> report(String reason) async {
    final result = await _repository.reportAuction(id, reason: reason);
    return result.isRight();
  }
}
