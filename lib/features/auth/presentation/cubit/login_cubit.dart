import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  Future<void> login({required String phone, required String password}) async {
    emit(state.copyWith(status: LoginStatus.loading));
    final result = await _repository.login(phone: phone, password: password);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoginStatus.failure, errorMessage: failure.message)),
      (_) => emit(state.copyWith(status: LoginStatus.success)),
    );
  }
}
