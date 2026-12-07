import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

/// بيانات إنشاء حساب بائع / مشتري (أو تمويل مالي).
class RegisterParams extends Equatable {
  const RegisterParams({
    required this.accountType,
    required this.fullName,
    required this.phone,
    required this.country,
    required this.city,
    required this.password,
    this.bio,
    this.avatarPath,
  });

  final AccountType accountType;
  final String fullName;

  /// الرقم بدون مفتاح الدولة.
  final String phone;
  final Country country;
  final String city;
  final String password;
  final String? bio;
  final String? avatarPath;

  String get fullPhone => '${country.dialCode}$phone';

  @override
  List<Object?> get props => [accountType, fullName, phone, country, city, password, bio, avatarPath];
}
