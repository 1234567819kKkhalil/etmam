import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';
import 'package:flutter/foundation.dart';

enum RegisterStatus { editing, submitting, success, failure }

final class RegisterState extends Equatable {
  const RegisterState({
    required this.accountType,
    required this.country,
    this.city,
    this.avatarPath,
    this.acceptedTerms = false,
    this.status = RegisterStatus.editing,
    this.errorMessage,
    this.user,
  });

  final AccountType accountType;
  final Country country;
  final String? city;
  final String? avatarPath;
  final bool acceptedTerms;
  final RegisterStatus status;
  final String? errorMessage;
  final User? user;

  bool get isSubmitting => status == RegisterStatus.submitting;

  /// لتغيير حقل لـ null استعمل دالة: copyWith(city: () => null).
  RegisterState copyWith({
    Country? country,
    ValueGetter<String?>? city,
    ValueGetter<String?>? avatarPath,
    bool? acceptedTerms,
    RegisterStatus? status,
    String? errorMessage,
    User? user,
  }) {
    return RegisterState(
      accountType: accountType,
      country: country ?? this.country,
      city: city != null ? city() : this.city,
      avatarPath: avatarPath != null ? avatarPath() : this.avatarPath,
      acceptedTerms: acceptedTerms ?? this.acceptedTerms,
      status: status ?? this.status,
      errorMessage: errorMessage,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [accountType, country, city, avatarPath, acceptedTerms, status, errorMessage, user];
}
