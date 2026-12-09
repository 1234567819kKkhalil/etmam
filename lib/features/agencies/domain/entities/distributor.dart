import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// «نوع التوزيع» (شيبس VD-F02 وسطر بالتفاصيل).
enum DistributionType {
  exclusive('exclusive'),
  nonExclusive('non_exclusive'),
  wholesale('wholesale'),
  retail('retail');

  DistributionType(this.apiValue);

  final String apiValue;

  static DistributionType fromApi(String? value) =>
      values.firstWhere((type) => type.apiValue == value, orElse: () => DistributionType.wholesale);
}

/// موزّع (VD02 والتفاصيل VD-DD01): شركة توزيع بتدوّر على منتجات ووكالات جديدة.
class Distributor extends Equatable {
  const Distributor({
    required this.id,
    required this.name,
    required this.company,
    required this.category,
    required this.type,
    required this.country,
    required this.city,
    required this.coverage,
    required this.fleet,
    required this.salesPoints,
    required this.foundedYear,
    required this.description,
    required this.seller,
    required this.images,
    required this.postedAt,
    this.verified = false,
    this.approved = false,
  });

  final String id;

  /// «شركة الساحل للتوزيع».
  final String name;

  /// اسم الشركة / المالك («مؤسسة الساحل للتجارة والتوزيع»).
  final String company;
  final TradeCategory category;
  final DistributionType type;
  final Country country;
  final String city;

  /// مناطق التغطية («الرياض، القصيم»).
  final String coverage;

  /// عدد سيارات التوزيع.
  final int fleet;

  /// عدد نقاط البيع اللي بيوصلها («+220»).
  final int salesPoints;
  final int foundedYear;
  final String description;
  final ProjectSeller seller;
  final List<String> images;
  final DateTime postedAt;

  /// شارة «موثّق» (وإلا «جديد») والصح البنفسجي جنب السطر التاني.
  final bool verified;

  /// «موزّع معتمد» بدل «موزّع».
  final bool approved;

  String? get coverImage => images.isEmpty ? null : images.first;

  @override
  List<Object?> get props => [
    id,
    name,
    company,
    category,
    type,
    country,
    city,
    coverage,
    fleet,
    salesPoints,
    foundedYear,
    description,
    seller,
    images,
    postedAt,
    verified,
    approved,
  ];
}
