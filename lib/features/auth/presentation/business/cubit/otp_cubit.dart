import 'dart:async';

import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/repositories/auth_repository.dart';
import 'package:etmam/features/auth/presentation/business/cubit/otp_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// رمز التحقق: إدخال الرمز، العدّاد، التأكيد، وإعادة الإرسال.
class OtpCubit extends Cubit<OtpState> {
  OtpCubit(this._repository, {required OtpChallenge challenge})
    : super(OtpState(challenge: challenge, secondsLeft: challenge.resendAfterSeconds)) {
    _startCountdown();
  }

  final AuthRepository _repository;
  Timer? _timer;

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondsLeft <= 1) timer.cancel();
      emit(state.copyWith(secondsLeft: state.secondsLeft - 1 < 0 ? 0 : state.secondsLeft - 1));
    });
  }

  void codeChanged(String code) {
    if (code == state.code) return;
    // أي تعديل بيمسح رسالة الخطأ القديمة
    emit(state.copyWith(code: code, status: OtpStatus.idle));
  }

  Future<void> verify() async {
    if (!state.isComplete || state.isBusy) return;
    emit(state.copyWith(status: OtpStatus.verifying));
    final result = await _repository.verifyOtp(challengeId: state.challenge.id, code: state.code);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: OtpStatus.failure, errorMessage: failure.message, code: '')),
      (user) => emit(state.copyWith(status: OtpStatus.verified, user: user)),
    );
  }

  Future<void> resend() async {
    if (!state.canResend) return;
    emit(state.copyWith(status: OtpStatus.resending));
    final result = await _repository.resendOtp(state.challenge.id);
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: OtpStatus.failure, errorMessage: failure.message)),
      (challenge) {
        emit(
          state.copyWith(
            challenge: challenge,
            code: '',
            secondsLeft: challenge.resendAfterSeconds,
            status: OtpStatus.resent,
          ),
        );
        _startCountdown();
      },
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
