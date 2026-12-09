import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_category.dart';
import 'package:etmam/features/auth/domain/entities/account_type.dart';
import 'package:etmam/features/industries/domain/entities/industry.dart';

/// بيانات إعلان الحساب التجاري وهو بينكتب (AD-AG / AD-DS / AD-PR / AD-FC).
/// الحقول اللي مش لنوع الحساب بتضل فاضية. المنتجات بفيجما نفس خانات الموزّع.
class BusinessAdDraft extends Equatable {
  const BusinessAdDraft({
    required this.kind,
    this.photos = const [],
    this.name = '',
    this.company = '',
    this.description = '',
    this.country = Country.saudi,
    this.city,
    this.category,
    this.agencyType = AgencyType.exclusive,
    this.coverage = '',
    this.capital,
    this.negotiable = false,
    this.distributionType,
    this.regions = const [],
    this.fleet,
    this.salesPoints,
    this.foundedYear,
    this.industry,
    this.sells = '',
    this.leadTime,
  });

  final BusinessKind kind;

  /// مسارات الصور على الجهاز (لحد 6).
  final List<String> photos;

  /// اسم الوكالة / الموزّع / المصنع.
  final String name;

  /// اسم المؤسسة أو الشركة (المالك). بيبدأ من بيانات الحساب.
  final String company;
  final String description;
  final Country country;
  final String? city;

  /// قسم الوكالة أو قطاع التوزيع.
  final TradeCategory? category;

  // ---------- وكالة ----------
  final AgencyType agencyType;

  /// منطقة التغطية المطلوبة («منطقة الرياض»).
  final String coverage;

  /// رأس المال المطلوب بعملة [country].
  final num? capital;
  final bool negotiable;

  // ---------- موزّع / منتجات ----------
  final DistributionType? distributionType;

  /// مناطق التغطية («الرياض»، «القصيم»).
  final List<String> regions;
  final int? fleet;
  final int? salesPoints;
  final int? foundedYear;

  // ---------- مصنع ----------
  final Industry? industry;

  /// «شو بيبيع».
  final String sells;

  /// «مدة التوريد للكويت».
  final String? leadTime;

  static const int maxPhotos = 6;
  static const int maxDescription = 200;

  BusinessAdDraft copyWith({
    List<String>? photos,
    String? name,
    String? company,
    String? description,
    Country? country,
    String? city,
    bool clearCity = false,
    TradeCategory? category,
    AgencyType? agencyType,
    String? coverage,
    num? capital,
    bool clearCapital = false,
    bool? negotiable,
    DistributionType? distributionType,
    List<String>? regions,
    int? fleet,
    bool clearFleet = false,
    int? salesPoints,
    bool clearSalesPoints = false,
    int? foundedYear,
    Industry? industry,
    String? sells,
    String? leadTime,
  }) {
    return BusinessAdDraft(
      kind: kind,
      photos: photos ?? this.photos,
      name: name ?? this.name,
      company: company ?? this.company,
      description: description ?? this.description,
      country: country ?? this.country,
      city: clearCity ? null : city ?? this.city,
      category: category ?? this.category,
      agencyType: agencyType ?? this.agencyType,
      coverage: coverage ?? this.coverage,
      capital: clearCapital ? null : capital ?? this.capital,
      negotiable: negotiable ?? this.negotiable,
      distributionType: distributionType ?? this.distributionType,
      regions: regions ?? this.regions,
      fleet: clearFleet ? null : fleet ?? this.fleet,
      salesPoints: clearSalesPoints ? null : salesPoints ?? this.salesPoints,
      foundedYear: foundedYear ?? this.foundedYear,
      industry: industry ?? this.industry,
      sells: sells ?? this.sells,
      leadTime: leadTime ?? this.leadTime,
    );
  }

  @override
  List<Object?> get props => [
    kind,
    photos,
    name,
    company,
    description,
    country,
    city,
    category,
    agencyType,
    coverage,
    capital,
    negotiable,
    distributionType,
    regions,
    fleet,
    salesPoints,
    foundedYear,
    industry,
    sells,
    leadTime,
  ];
}
