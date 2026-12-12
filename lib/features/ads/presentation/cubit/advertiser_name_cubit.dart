import 'package:equatable/equatable.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

enum AdvertiserNameStatus { checking, missing, saving, ready }

final class AdvertiserNameState extends Equatable {
  const AdvertiserNameState({this.status = AdvertiserNameStatus.checking, this.errorMessage});

  final AdvertiserNameStatus status;
  final String? errorMessage;

  bool get isSaving => status == AdvertiserNameStatus.saving;

  AdvertiserNameState copyWith({AdvertiserNameStatus? status, String? errorMessage}) =>
      AdvertiserNameState(status: status ?? this.status, errorMessage: errorMessage);

  @override
  List<Object?> get props => [status, errorMessage];
}

/// «أضف إعلانك»: الحساب بينعمل برقم الجوال بس، فأول إعلان بنطلب الاسم لحاله
/// (ولا إشي غيره). باقي البيانات مكانها «توثيق الحساب».
class AdvertiserNameCubit extends Cubit<AdvertiserNameState> {
  AdvertiserNameCubit(this._repository) : super(const AdvertiserNameState());

  final AccountRepository _repository;

  Future<void> check() async {
    final result = await _repository.getAccount();
    if (isClosed) return;
    // إذا ما قدرنا نجيب الحساب ما بنوقّفه: السيرفر بيرفض النشر بدون اسم
    final hasName = result.fold((_) => true, (account) => account.hasName);
    emit(state.copyWith(status: hasName ? AdvertiserNameStatus.ready : AdvertiserNameStatus.missing));
  }

  /// true إذا انحفظ الاسم.
  Future<bool> save(String name) async {
    if (state.isSaving || name.trim().isEmpty) return false;
    emit(state.copyWith(status: AdvertiserNameStatus.saving));
    final result = await _repository.updateName(name.trim());
    if (isClosed) return result.isRight();
    final failure = result.getLeft().toNullable();
    emit(
      failure == null
          ? state.copyWith(status: AdvertiserNameStatus.ready)
          : state.copyWith(status: AdvertiserNameStatus.missing, errorMessage: failure.message),
    );
    return failure == null;
  }
}
