import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';

/// كل بيانات الحساب التجاري (وكالة، موزّع، منتجات، مصنع).
/// الحقول اللي مش لنوع معيّن بتضل null أو فاضية.
class BusinessRegisterParams extends Equatable {
  const BusinessRegisterParams({
    required this.kind,
    required this.fullName,
    required this.roleId,
    required this.phone,
    required this.phoneCountry,
    required this.password,
    required this.companyName,
    required this.hqCountry,
    required this.hqCity,
    required this.sectorIds,
    required this.skipVerification,
    this.avatarPath,
    this.brandName,
    this.logoPath,
    this.establishedYear,
    this.coverageIds = const [],
    this.fleetSize,
    this.pointsOfSale,
    this.channelIds = const [],
    this.supplierTypeId,
    this.shippingIds = const [],
    this.crNumber,
    this.crFilePath,
  });

  final BusinessKind kind;

  // الخطوة 1: الشخص المسؤول
  final String fullName;
  final String roleId;
  final String phone;
  final Country phoneCountry;
  final String password;
  final String? avatarPath;

  // الخطوة 2: الشركة
  final String companyName;
  final String? brandName;
  final Country hqCountry;
  final String hqCity;
  final List<String> sectorIds;
  final String? logoPath;
  final int? establishedYear;
  final List<String> coverageIds;
  final String? supplierTypeId;
  final List<String> shippingIds;

  // القدرة التشغيلية (موزّع)
  final int? fleetSize;
  final int? pointsOfSale;
  final List<String> channelIds;

  // التوثيق
  final bool skipVerification;
  final String? crNumber;
  final String? crFilePath;

  String get fullPhone => '${phoneCountry.dialCode}$phone';

  @override
  List<Object?> get props => [
    kind,
    fullName,
    roleId,
    phone,
    phoneCountry,
    password,
    avatarPath,
    companyName,
    brandName,
    hqCountry,
    hqCity,
    sectorIds,
    logoPath,
    establishedYear,
    coverageIds,
    supplierTypeId,
    shippingIds,
    fleetSize,
    pointsOfSale,
    channelIds,
    skipVerification,
    crNumber,
    crFilePath,
  ];
}
