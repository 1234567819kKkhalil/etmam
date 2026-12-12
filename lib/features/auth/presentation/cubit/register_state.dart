import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/otp_challenge.dart';

enum RegisterStatus { editing, submitting, otpSent, failure }

final class RegisterState extends Equatable {
  const RegisterState({
    required this.accountType,
    required this.country,
    this.businessKind,
    this.acceptedTerms = false,
    this.status = RegisterStatus.editing,
    this.errorMessage,
    this.challenge,
  });

  final AccountType accountType;

  /// للحسابات التجارية بس.
  final BusinessKind? businessKind;

  /// دولة رقم الجوال (وجنسية الحساب).
  final Country country;
  final bool acceptedTerms;
  final RegisterStatus status;
  final String? errorMessage;
  final OtpChallenge? challenge;

  bool get isSubmitting => status == RegisterStatus.submitting;

  RegisterState copyWith({
    Country? country,
    bool? acceptedTerms,
    RegisterStatus? status,
    String? errorMessage,
    OtpChallenge? challenge,
  }) {
    return RegisterState(
      accountType: accountType,
      businessKind: businessKind,
      country: country ?? this.country,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      status: status ?? this.status,
      errorMessage: errorMessage,
      challenge: challenge ?? this.challenge,
    );
  }

  @override
  List<Object?> get props => [accountType, businessKind, country, acceptedTerms, status, errorMessage, challenge];
}
