import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

/// إنشاء حساب لأي نوع: رقم الجوال بس، وبعده رمز تحقق.
/// باقي البيانات (الاسم، المدينة، بيانات الشركة...) بتنطلب بـ «توثيق الحساب»،
/// والاسم لحاله أول ما يضيف إعلان.
class RegisterParams extends Equatable {
  const RegisterParams({required this.accountType, required this.phone, required this.country, this.businessKind});

  final AccountType accountType;

  /// للحسابات التجارية بس: وكالة، موزّع، منتجات، أو مصنع.
  final BusinessKind? businessKind;

  /// الرقم بدون مفتاح الدولة.
  final String phone;

  /// دولة الرقم، وهي جنسية الحساب (منها بتطلع بانرات الرئيسية).
  final Country country;

  String get fullPhone => '${country.dialCode}$phone';

  @override
  List<Object?> get props => [accountType, businessKind, phone, country];
}
