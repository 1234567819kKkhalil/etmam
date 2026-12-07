import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/features/rent/domain/entities/rental.dart';
import 'package:etmam/features/rent/domain/repositories/rentals_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class RentalDetailsState extends Equatable {
  const RentalDetailsState({
    this.status = LoadStatus.loading,
    this.preview,
    this.details,
    this.selected,
    this.favorite = false,
    this.errorMessage,
  });

  final LoadStatus status;
  final RentListing? preview;
  final RentalDetails? details;

  /// المدة المختارة بكرت «مدة الإيجار» (السعر فوق بيتغيّر معها).
  final RentDuration? selected;
  final bool favorite;
  final String? errorMessage;

  /// السعر والمدة اللي بيطلعوا بكرت العنوان.
  RentOption? get selectedOption {
    final details = this.details;
    if (details == null) return null;
    for (final option in details.options) {
      if (option.duration == selected) return option;
    }
    return RentOption(details.duration, details.price ?? 0);
  }

  RentalDetailsState copyWith({
    LoadStatus? status,
    RentalDetails? details,
    RentDuration? selected,
    bool? favorite,
    String? errorMessage,
  }) {
    return RentalDetailsState(
      status: status ?? this.status,
      preview: preview,
      details: details ?? this.details,
      selected: selected ?? this.selected,
      favorite: favorite ?? this.favorite,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, preview, details, selected, favorite, errorMessage];
}

/// RD01–RD06 · تفاصيل الإيجار.
class RentalDetailsCubit extends Cubit<RentalDetailsState> {
  RentalDetailsCubit(this._repository, {required this.id, RentListing? preview})
    : super(RentalDetailsState(preview: preview));

  final RentalsRepository _repository;
  final String id;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getRental(id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoadStatus.failure, errorMessage: failure.message)),
      (details) => emit(
        state.copyWith(
          status: LoadStatus.ready,
          details: details,
          selected: details.duration,
          favorite: details.favorite,
        ),
      ),
    );
  }

  void selectDuration(RentDuration duration) => emit(state.copyWith(selected: duration));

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
    final result = await _repository.reportRental(id, reason: reason);
    return result.isRight();
  }
}
