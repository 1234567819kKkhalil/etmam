import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/error/error_handler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class TradeDetailsState<T> extends Equatable {
  const TradeDetailsState({this.status = LoadStatus.loading, this.item, this.saved = false, this.errorMessage});

  final LoadStatus status;
  final T? item;

  /// القلب فوق الصورة.
  final bool saved;
  final String? errorMessage;

  TradeDetailsState<T> copyWith({LoadStatus? status, T? item, bool? saved, String? errorMessage}) =>
      TradeDetailsState<T>(
        status: status ?? this.status,
        item: item ?? this.item,
        saved: saved ?? this.saved,
        errorMessage: errorMessage,
      );

  @override
  List<Object?> get props => [status, item, saved, errorMessage];
}

/// تفاصيل وكالة / موزّع / منتج / مصنع: بتفتح فوراً بالبيانات اللي جاية من الكرت وبتتحدّث من السيرفر.
class TradeDetailsCubit<T> extends Cubit<TradeDetailsState<T>> {
  TradeDetailsCubit(this._fetch, {T? initial})
    : super(initial == null ? TradeDetailsState<T>() : TradeDetailsState<T>(status: LoadStatus.ready, item: initial));

  final ResultFuture<T> Function() _fetch;

  Future<void> load() async {
    if (state.item == null) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _fetch();
    if (isClosed) return;
    result.fold(
      // إذا عنا نسخة من الكرت بنضل نعرضها
      (failure) => emit(
        state.copyWith(
          status: state.item == null ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (item) => emit(state.copyWith(status: LoadStatus.ready, item: item)),
    );
  }

  void toggleSaved() => emit(state.copyWith(saved: !state.saved));
}
