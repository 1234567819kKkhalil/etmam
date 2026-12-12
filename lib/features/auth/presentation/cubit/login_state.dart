import 'package:equatable/equatable.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';

enum LoginStatus { initial, loading, otpSent, failure }

final class LoginState extends Equatable {
  const LoginState({this.status = LoginStatus.initial, this.errorMessage, this.challenge});

  final LoginStatus status;
  final String? errorMessage;

  /// الرمز اللي انبعت على الجوال (لشاشة رمز التحقق).
  final OtpChallenge? challenge;

  bool get isLoading => status == LoginStatus.loading;

  LoginState copyWith({LoginStatus? status, String? errorMessage, OtpChallenge? challenge}) =>
      LoginState(status: status ?? this.status, errorMessage: errorMessage, challenge: challenge ?? this.challenge);

  @override
  List<Object?> get props => [status, errorMessage, challenge];
}
