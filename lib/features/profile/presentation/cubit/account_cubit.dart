import 'package:equatable/equatable.dart';
import 'package:etmam/core/bloc/load_status.dart';
import 'package:etmam/core/session/session_manager.dart';
import 'package:etmam/features/profile/domain/entities/account.dart';
import 'package:etmam/features/profile/domain/repositories/account_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

final class AccountState extends Equatable {
  const AccountState({this.status = LoadStatus.loading, this.account, this.errorMessage});

  final LoadStatus status;
  final MyAccount? account;
  final String? errorMessage;

  AccountState copyWith({LoadStatus? status, MyAccount? account, String? errorMessage}) => AccountState(
    status: status ?? this.status,
    account: account ?? this.account,
    errorMessage: errorMessage,
  );

  @override
  List<Object?> get props => [status, account, errorMessage];
}

/// ST01 · حسابي، وتسجيل الخروج (ST13) وحذف الحساب (ST14).
class AccountCubit extends Cubit<AccountState> {
  AccountCubit(this._repository, this._session) : super(const AccountState());

  final AccountRepository _repository;
  final SessionManager _session;

  Future<void> load({bool silent = false}) async {
    if (!silent || state.account == null) emit(state.copyWith(status: LoadStatus.loading));
    final result = await _repository.getAccount();
    if (isClosed) return;
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: state.account == null ? LoadStatus.failure : LoadStatus.ready,
          errorMessage: failure.message,
        ),
      ),
      (account) => emit(state.copyWith(status: LoadStatus.ready, account: account)),
    );
  }

  /// بعد التعديل من صفحة فرعية (بدون ما نستنى السيرفر).
  void updated(MyAccount account) => emit(state.copyWith(status: LoadStatus.ready, account: account));

  /// ST13: الجلسة بتتسكّر حتى لو السيرفر ما رد، والراوتر بيرجّع لتسجيل الدخول.
  Future<void> logout() async {
    await _repository.logout();
    await _session.logout();
  }

  /// ST14: بيرجع false إذا فشل (والرسالة بـ errorMessage).
  Future<bool> deleteAccount({String? reason}) async {
    final result = await _repository.deleteAccount(reason: reason);
    final error = result.fold((failure) => failure.message, (_) => null);
    if (error != null) {
      if (!isClosed) emit(state.copyWith(errorMessage: error));
      return false;
    }
    await _session.logout();
    return true;
  }
}
