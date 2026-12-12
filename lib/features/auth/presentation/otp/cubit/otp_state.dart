import 'package:equatable/equatable.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';

enum OtpStatus { idle, verifying, verified, failure, resending, resent }

final class OtpState extends Equatable {
  const OtpState({
    required this.challenge,
    required this.secondsLeft,
    this.code = '',
    this.status = OtpStatus.idle,
    this.errorMessage,
    this.user,
  });

  final OtpChallenge challenge;
  final String code;
  final int secondsLeft;
  final OtpStatus status;
  final String? errorMessage;
  final User? user;

  bool get isComplete => code.length == challenge.codeLength;
  bool get canResend => secondsLeft == 0 && status != OtpStatus.resending;
  bool get isBusy => status == OtpStatus.verifying || status == OtpStatus.resending;

  /// «00:42»
  String get countdown {
    final minutes = (secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (secondsLeft % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  OtpState copyWith({
    OtpChallenge? challenge,
    String? code,
    int? secondsLeft,
    OtpStatus? status,
    String? errorMessage,
    User? user,
  }) {
    return OtpState(
      challenge: challenge ?? this.challenge,
      code: code ?? this.code,
      secondsLeft: secondsLeft ?? this.secondsLeft,
      status: status ?? this.status,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [challenge, code, secondsLeft, status, errorMessage, user];
}
