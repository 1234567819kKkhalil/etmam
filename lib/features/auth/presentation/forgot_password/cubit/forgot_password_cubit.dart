import 'dart:async';

import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/forgot_password/cubit/forgot_password_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// نسيت كلمة المرور: رقم الجوال ← رمز التحقق ← كلمة جديدة ← تم.
class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  ForgotPasswordCubit(this._repository, {required Country initialCountry})
    : super(ForgotPasswordState(country: initialCountry));

  final AuthRepository _repository;
  Timer? _timer;

  void countryChanged(Country country) => emit(state.copyWith(country: country));

  // ---------- 1 · رقم الجوال ----------

  Future<void> sendCode(String phone) async {
    if (state.isLoading) return;
    emit(state.copyWith(status: ForgotPasswordStatus.loading));
    final result = await _repository.requestPasswordReset(phone: '${state.country.dialCode}$phone');
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: ForgotPasswordStatus.failure, errorMessage: failure.message)),
      (challenge) {
        emit(
          state.copyWith(
            step: ForgotPasswordStep.code,
            status: ForgotPasswordStatus.idle,
            challenge: challenge,
            code: '',
            secondsLeft: challenge.resendAfterSeconds,
          ),
        );
        _startCountdown();
      },
    );
  }

  // ---------- 2 · رمز التحقق ----------

  void codeChanged(String code) {
    if (code == state.code) return;
    emit(state.copyWith(code: code, status: ForgotPasswordStatus.idle));
  }

  Future<void> verifyCode() async {
    final challenge = state.challenge;
    if (challenge == null || !state.isCodeComplete || state.isLoading) return;
    emit(state.copyWith(status: ForgotPasswordStatus.loading));
    final result = await _repository.verifyPasswordResetCode(challengeId: challenge.id, code: state.code);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: ForgotPasswordStatus.failure, errorMessage: failure.message, code: '')),
      (token) {
        _timer?.cancel();
        emit(
          state.copyWith(step: ForgotPasswordStep.newPassword, status: ForgotPasswordStatus.idle, resetToken: token),
        );
      },
    );
  }

  Future<void> resend() async {
    final challenge = state.challenge;
    if (challenge == null || !state.canResend) return;
    emit(state.copyWith(status: ForgotPasswordStatus.loading));
    final result = await _repository.resendOtp(challenge.id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: ForgotPasswordStatus.failure, errorMessage: failure.message)),
      (next) {
        emit(
          state.copyWith(
            challenge: next,
            code: '',
            secondsLeft: next.resendAfterSeconds,
            status: ForgotPasswordStatus.resent,
          ),
        );
        _startCountdown();
      },
    );
  }

  // ---------- 3 · كلمة جديدة ----------

  Future<void> savePassword(String password) async {
    final token = state.resetToken;
    if (token == null || state.isLoading) return;
    emit(state.copyWith(status: ForgotPasswordStatus.loading));
    final result = await _repository.resetPassword(resetToken: token, newPassword: password);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: ForgotPasswordStatus.failure, errorMessage: failure.message)),
      (_) => emit(state.copyWith(status: ForgotPasswordStatus.completed)),
    );
  }

  // ---------- التنقّل ----------

  /// «تغيير الرقم» أو الرجوع من أي خطوة: بيرجع لرقم الجوال (الرقم المكتوب بيضل).
  void changeNumber() {
    _timer?.cancel();
    emit(state.copyWith(step: ForgotPasswordStep.phone, status: ForgotPasswordStatus.idle, code: '', secondsLeft: 0));
  }

  /// سهم الرجوع / زر الرجوع بالجوال. بيرجع false إذا لازم تتسكّر الشاشة.
  bool back() {
    if (state.step == ForgotPasswordStep.phone || state.isLoading) return state.isLoading;
    changeNumber();
    return true;
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondsLeft <= 1) timer.cancel();
      emit(state.copyWith(secondsLeft: state.secondsLeft > 0 ? state.secondsLeft - 1 : 0));
    });
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
