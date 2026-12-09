import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';

/// خانة من «بيانات خاصة بالقسم» أو «تفاصيل العقار» أو «شروط الإيجار».
/// [key] بيروح للسيرفر، و[label] و[hint] جاهزين من السيرفر بلغة المستخدم.
class AdSpecField extends Equatable {
  const AdSpecField({required this.key, required this.label, this.hint = ''});

  final String key;
  final String label;
  final String hint;

  @override
  List<Object?> get props => [key, label, hint];
}

/// اللي بيتغيّر من قسم لقسم بشاشات «بيانات الإعلان» و«بيانات السوم» و«مشروع خاص»
/// (فيجما AD-BS01–31 و AS02–32 و AP02–32): عنوان الكرت وخاناته، «يشمل البيع»، والأمثلة.
class CategoryFormSpec extends Equatable {
  const CategoryFormSpec({
    required this.cardTitle,
    required this.fields,
    required this.includes,
    this.defaultIncludes = const {},
    this.hasOwnership = true,
    this.titleHint = '',
    this.summaryHint = '',
    this.addressHint = '',
    this.reasonHint = '',
    this.privateSummaryHint = '',
    this.priceHint = '',
    this.country = Country.saudi,
    this.city,
  });

  /// «أرقام المطعم»، «بيانات الرخصة»...
  final String cardTitle;
  final List<AdSpecField> fields;

  /// شيبس «يشمل البيع».
  final List<String> includes;

  /// الشيبس المختارة أول ما تفتح الشاشة.
  final Set<String> defaultIncludes;

  /// «الملكية والإيجار» (ما إلها داعي بالرخص التجارية و«أخرى»).
  final bool hasOwnership;
  final String titleHint;
  final String summaryHint;
  final String addressHint;
  final String reasonHint;

  /// «وصف مختصر» الطويل بالمشروع الخاص.
  final String privateSummaryHint;
  final String priceHint;

  /// الدولة والمدينة المقترحة أول ما تفتح الشاشة.
  final Country country;
  final String? city;

  @override
  List<Object?> get props => [
    cardTitle,
    fields,
    includes,
    defaultIncludes,
    hasOwnership,
    titleHint,
    summaryHint,
    addressHint,
    reasonHint,
    privateSummaryHint,
    priceHint,
    country,
    city,
  ];
}

/// اللي بيتغيّر من نوع عقار لنوع بشاشات «بيانات الإيجار» (فيجما AR02–AR07).
class RentFormSpec extends Equatable {
  const RentFormSpec({
    required this.detailsTitle,
    required this.details,
    required this.amenities,
    required this.terms,
    this.periodHints = const {},
    this.defaultPeriods = const {},
    this.defaultAmenities = const {},
    this.titleHint = '',
    this.summaryHint = '',
    this.districtHint = '',
    this.country = Country.saudi,
    this.city,
  });

  /// «تفاصيل الشقة».
  final String detailsTitle;

  /// خانات تفاصيل النوع (8).
  final List<AdSpecField> details;

  /// شيبس «المرافق والمزايا».
  final List<String> amenities;

  /// «شروط الإيجار» (4 خانات).
  final List<AdSpecField> terms;

  /// مثال السعر لكل مدة.
  final Map<RentPeriod, String> periodHints;

  /// المدد المفعّلة أول ما تفتح الشاشة.
  final Set<RentPeriod> defaultPeriods;
  final Set<String> defaultAmenities;
  final String titleHint;
  final String summaryHint;
  final String districtHint;
  final Country country;
  final String? city;

  @override
  List<Object?> get props => [
    detailsTitle,
    details,
    amenities,
    terms,
    periodHints,
    defaultPeriods,
    defaultAmenities,
    titleHint,
    summaryHint,
    districtHint,
    country,
    city,
  ];
}

/// مدد الإيجار (AR02 «مدد الإيجار والأسعار»).
enum RentPeriod {
  daily('daily'),
  weekly('weekly'),
  monthly('monthly'),
  yearly('yearly');

  RentPeriod(this.apiValue);

  final String apiValue;
}
