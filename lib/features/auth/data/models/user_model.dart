import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.phone,
    required super.countryCode,
    super.city,
    super.accountType,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'].toString(),
    name: json['name'] as String? ?? '',
    phone: json['phone'] as String? ?? '',
    countryCode: json['country_code'] as String? ?? 'KW',
    city: json['city'] as String?,
    accountType: AccountType.fromApi(json['account_type'] as String?),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'phone': phone,
    'country_code': countryCode,
    'city': city,
    'account_type': accountType.apiValue,
  };
}
