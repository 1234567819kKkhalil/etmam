import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';

/// الخطوات التلاتة تحت عنوان الهيدر (رقم الجوال، رمز التحقق، كلمة جديدة).
enum ForgotPasswordStep { phone, code, newPassword }

enum ForgotPasswordStatus { idle, loading, failure, resent, completed }

final class ForgotPasswordState extends Equatable {
  const ForgotPasswordState({
    required this.country,
    this.step = ForgotPasswordStep.phone,
    this.status = ForgotPasswordStatus.idle,
    this.challenge,
    this.code = '',
    this.secondsLeft = 0,
    this.resetToken,
    this.errorMessage,
  });

  final Country country;
  final ForgotPasswordStep step;
  final ForgotPasswordStatus status;
  final OtpChallenge? challenge;
  final String code;
  final int secondsLeft;

  /// بيوصل من السيرفر بعد ما الرمز يطلع صح، وبينبعت مع كلمة المرور الجديدة.
  final String? resetToken;
  final String? errorMessage;

  bool get isLoading => status == ForgotPasswordStatus.loading;
  bool get hasCodeError => status == ForgotPasswordStatus.failure && step == ForgotPasswordStep.code;
  bool get isCodeComplete => challenge != null && code.length == challenge!.codeLength;
  bool get canResend => secondsLeft == 0 && !isLoading;

  /// «00:42»
  String get countdown {
    final minutes = (secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (secondsLeft % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  ForgotPasswordState copyWith({
    Country? country,
    ForgotPasswordStep? step,
    ForgotPasswordStatus? status,
    OtpChallenge? challenge,
    String? code,
    int? secondsLeft,
    String? resetToken,
    String? errorMessage,
  }) {
    return ForgotPasswordState(
      country: country ?? this.country,
      step: step ?? this.step,
      status: status ?? this.status,
      challenge: challenge ?? this.challenge,
      code: code ?? this.code,
      secondsLeft: secondsLeft ?? this.secondsLeft,
      resetToken: resetToken ?? this.resetToken,
      // الرسالة بتنمسح مع أي تغيير ما بيبعتها من جديد
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [country, step, status, challenge, code, secondsLeft, resetToken, errorMessage];
}
