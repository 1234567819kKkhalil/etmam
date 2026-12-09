import 'package:equatable/equatable.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.name,
    required this.phone,
    required this.countryCode,
    this.city,
    this.accountType = AccountType.sellerBuyer,
    this.businessKind,
    this.businessName,
  });

  final String id;
  final String name;
  final String phone;
  final String countryCode;
  final String? city;
  final AccountType accountType;

  /// للحسابات التجارية بس: وكالة، موزّع، منتجات، أو مصنع.
  final BusinessKind? businessKind;

  /// اسم الشركة / المؤسسة («مؤسسة رواسي للتجارة»).
  final String? businessName;

  @override
  List<Object?> get props => [id, name, phone, countryCode, city, accountType, businessKind, businessName];
}
