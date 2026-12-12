import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// تسجيل الدخول برقم الجوال: بيطلب رمز تحقق، والتأكيد بشاشة الرمز.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginState());

  final AuthRepository _repository;

  /// [phone] بمفتاح الدولة: +966551234567
  Future<void> requestOtp({required String phone}) async {
    if (state.isLoading) return;
    emit(state.copyWith(status: LoginStatus.loading));
    final result = await _repository.requestLoginOtp(phone: phone);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: LoginStatus.failure, errorMessage: failure.message)),
      (challenge) => emit(state.copyWith(status: LoginStatus.otpSent, challenge: challenge)),
    );
  }

  /// بعد ما يرجع من رمز التحقق (تغيير الرقم).
  void resetStatus() => emit(state.copyWith(status: LoginStatus.initial));
}
