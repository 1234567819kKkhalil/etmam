import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';

/// نوع الإعلان (AD01): بيع وتقبيل، مشروع خاص، سوم، إيجار.
enum AdType {
  sale('sale'),
  privateProject('private'),
  auction('auction'),
  rent('rent');

  AdType(this.apiValue);

  final String apiValue;
}

/// نوع العقار بالإيجار (AR01).
enum RentPropertyType {
  apartment('apartment'),
  villa('villa'),
  land('land'),
  chalet('chalet'),
  room('room'),
  shop('shop');

  RentPropertyType(this.apiValue);

  final String apiValue;
}

/// «المكان ملك ولا إيجار؟».
enum PropertyOwnership {
  owned('owned'),
  leased('leased'),
  leaseExpired('lease_expired');

  PropertyOwnership(this.apiValue);

  final String apiValue;
}

/// «مدة السوم»: 24 ساعة، 3 أيام، 7 أيام، 14 يوم.
enum AuctionDuration {
  day(Duration(hours: 24)),
  threeDays(Duration(days: 3)),
  week(Duration(days: 7)),
  twoWeeks(Duration(days: 14));

  AuctionDuration(this.duration);

  final Duration duration;
}

/// نوع الإعلان مع القسم (أو نوع العقار): اللي بتنفتح فيه شاشة البيانات.
class AdTarget extends Equatable {
  const AdTarget.project(this.type, ProjectCategory this.category) : rentType = null;

  const AdTarget.rent(RentPropertyType this.rentType) : type = AdType.rent, category = null;

  final AdType type;
  final ProjectCategory? category;
  final RentPropertyType? rentType;

  @override
  List<Object?> get props => [type, category, rentType];
}

/// ترخيص مفعّل مع تاريخ انتهائه (null = لسا ما اختار).
class AdLicense extends Equatable {
  const AdLicense({required this.key, this.active = true, this.expiresAt});

  final String key;
  final bool active;
  final DateTime? expiresAt;

  @override
  List<Object?> get props => [key, active, expiresAt];
}

/// كل اللي عبّاه البائع بشاشة البيانات. النصوص بـ[texts] بمفاتيح [AdFieldKey]
/// وبمفاتيح خانات القسم ([AdSpecField.key]).
class AdDraft extends Equatable {
  const AdDraft({
    required this.target,
    required this.country,
    this.city,
    this.texts = const {},
    this.photos = const [],
    this.negotiable = false,
    this.sharePercent = 100,
    this.stage = ProjectStage.operating,
    this.ownership = PropertyOwnership.owned,
    this.deedAvailable = true,
    this.leaseEndsAt,
    this.includes = const {},
    this.licenses = const [],
    this.documents = const [],
    this.auctionDuration = AuctionDuration.threeDays,
    this.auctionStartsAt,
    this.auctionEndsAt,
    this.contactChat = true,
    this.contactWhatsapp = false,
    this.coverPhoto,
    this.availableNow = true,
    this.availableFrom,
    this.periods = const {},
  });

  final AdTarget target;
  final Country country;
  final String? city;
  final Map<String, String> texts;
  final List<String> photos;
  final bool negotiable;

  /// 100 = بيع كامل، وأقل = حصة جزئية.
  final int sharePercent;
  final ProjectStage stage;
  final PropertyOwnership ownership;
  final bool deedAvailable;
  final DateTime? leaseEndsAt;

  /// «يشمل البيع» أو «المرافق والمزايا».
  final Set<String> includes;
  final List<AdLicense> licenses;
  final List<String> documents;
  final AuctionDuration auctionDuration;
  final DateTime? auctionStartsAt;
  final DateTime? auctionEndsAt;
  final bool contactChat;
  final bool contactWhatsapp;
  final String? coverPhoto;
  final bool availableNow;
  final DateTime? availableFrom;
  final Set<RentPeriod> periods;

  String text(String key) => texts[key]?.trim() ?? '';

  AdDraft copyWith({
    AdTarget? target,
    Country? country,
    String? Function()? city,
    Map<String, String>? texts,
    List<String>? photos,
    bool? negotiable,
    int? sharePercent,
    ProjectStage? stage,
    PropertyOwnership? ownership,
    bool? deedAvailable,
    DateTime? Function()? leaseEndsAt,
    Set<String>? includes,
    List<AdLicense>? licenses,
    List<String>? documents,
    AuctionDuration? auctionDuration,
    DateTime? Function()? auctionStartsAt,
    DateTime? Function()? auctionEndsAt,
    bool? contactChat,
    bool? contactWhatsapp,
    String? Function()? coverPhoto,
    bool? availableNow,
    DateTime? Function()? availableFrom,
    Set<RentPeriod>? periods,
  }) {
    return AdDraft(
      target: target ?? this.target,
      country: country ?? this.country,
      city: city == null ? this.city : city(),
      texts: texts ?? this.texts,
      photos: photos ?? this.photos,
      negotiable: negotiable ?? this.negotiable,
      sharePercent: sharePercent ?? this.sharePercent,
      stage: stage ?? this.stage,
      ownership: ownership ?? this.ownership,
      deedAvailable: deedAvailable ?? this.deedAvailable,
      leaseEndsAt: leaseEndsAt == null ? this.leaseEndsAt : leaseEndsAt(),
      includes: includes ?? this.includes,
      licenses: licenses ?? this.licenses,
      documents: documents ?? this.documents,
      auctionDuration: auctionDuration ?? this.auctionDuration,
      auctionStartsAt: auctionStartsAt == null ? this.auctionStartsAt : auctionStartsAt(),
      auctionEndsAt: auctionEndsAt == null ? this.auctionEndsAt : auctionEndsAt(),
      contactChat: contactChat ?? this.contactChat,
      contactWhatsapp: contactWhatsapp ?? this.contactWhatsapp,
      coverPhoto: coverPhoto == null ? this.coverPhoto : coverPhoto(),
      availableNow: availableNow ?? this.availableNow,
      availableFrom: availableFrom == null ? this.availableFrom : availableFrom(),
      periods: periods ?? this.periods,
    );
  }

  @override
  List<Object?> get props => [
    target,
    country,
    city,
    texts,
    photos,
    negotiable,
    sharePercent,
    stage,
    ownership,
    deedAvailable,
    leaseEndsAt,
    includes,
    licenses,
    documents,
    auctionDuration,
    auctionStartsAt,
    auctionEndsAt,
    contactChat,
    contactWhatsapp,
    coverPhoto,
    availableNow,
    availableFrom,
    periods,
  ];
}

/// مفاتيح النصوص الثابتة بكل الأنواع.
abstract final class AdFieldKey {
  static const String title = 'title';
  static const String summary = 'summary';
  static const String address = 'address';
  static const String price = 'price';
  static const String description = 'description';
  static const String reason = 'sale_reason';
  static const String annualRent = 'annual_rent';
  static const String leaseYears = 'lease_remaining';
  static const String openingPrice = 'opening_price';
  static const String minIncrement = 'min_increment';
  static const String reservePrice = 'reserve_price';
  static const String whatsapp = 'whatsapp';

  /// سعر مدة الإيجار: period_daily، period_monthly...
  static String period(RentPeriod period) => 'period_${period.apiValue}';
}

/// مفاتيح التراخيص الأربعة (AD-BS «التراخيص»).
abstract final class AdLicenseKey {
  static const String commercialRegister = 'commercial_register';
  static const String municipality = 'municipality';
  static const String civilDefense = 'civil_defense';
  static const String health = 'health_certificate';

  static const List<String> all = [commercialRegister, municipality, civilDefense, health];
}

/// نتيجة الإرسال: رقم الإعلان وهو «قيد المراجعة».
class SubmittedAd extends Equatable {
  const SubmittedAd({required this.id, required this.number});

  final String id;
  final int number;

  @override
  List<Object?> get props => [id, number];
}
