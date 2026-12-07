import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';
import 'package:etmam/features/home/domain/entities/listings_query.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';

/// أقسام الإيجار الستة (RL02).
enum RentCategory {
  apartment('apartment'),
  villa('villa'),
  land('land'),
  chalet('chalet'),
  room('room'),
  shop('shop');

  RentCategory(this.apiValue);

  final String apiValue;

  static RentCategory fromApi(String? value) =>
      values.firstWhere((category) => category.apiValue == value, orElse: () => RentCategory.apartment);
}

/// مدة الإيجار: يومي / شهري / سنوي.
enum RentDuration {
  daily('daily'),
  monthly('monthly'),
  yearly('yearly');

  RentDuration(this.apiValue);

  final String apiValue;

  static RentDuration fromApi(String? value) =>
      values.firstWhere((duration) => duration.apiValue == value, orElse: () => RentDuration.monthly);
}

/// كرت بقائمة «الإيجار» (RL01): السعر مع المدة («4,500 ريال / شهر»).
class RentListing extends Listing {
  const RentListing({
    required super.id,
    required super.number,
    required super.title,
    required super.country,
    required this.category,
    required this.duration,
    super.imageUrl,
    super.price,
    super.isNew,
    super.views,
    this.city,
  }) : super(kind: ListingKind.rent);

  final RentCategory category;

  /// مدة السعر اللي على الكرت.
  final RentDuration duration;
  final String? city;

  @override
  List<Object?> get props => [...super.props, category, duration, city];
}

/// خيار بكرت «مدة الإيجار» («سنوي · 54,000 ريال / سنة»).
class RentOption extends Equatable {
  const RentOption(this.duration, this.amount);

  final RentDuration duration;
  final num amount;

  @override
  List<Object?> get props => [duration, amount];
}

/// RD01–RD06 · تفاصيل إعلان إيجار. كل قسم إله تفاصيله ومرافقه وشروطه (بتيجي جاهزة من السيرفر).
class RentalDetails extends RentListing {
  const RentalDetails({
    required super.id,
    required super.number,
    required super.title,
    required super.country,
    required super.category,
    required super.duration,
    required this.subtitle,
    required this.address,
    required this.postedAt,
    required this.images,
    required this.seller,
    required this.options,
    required this.specsTitle,
    required this.specs,
    required this.description,
    super.price,
    super.views,
    super.city,
    this.tag,
    this.amenities = const [],
    this.terms = const [],
    this.latitude,
    this.longitude,
    this.favorite = false,
  });

  final String subtitle;
  final String address;
  final DateTime postedAt;
  final List<String> images;
  final ProjectSeller seller;

  /// الشيب جنب السعر («متاحة فوراً»، «الويكند 1,600»، «شامل الفواتير»).
  final String? tag;

  /// المدد اللي حددها المعلن.
  final List<RentOption> options;

  /// «تفاصيل الشقة» / «تفاصيل الأرض»...
  final String specsTitle;
  final List<ProjectStat> specs;
  final List<String> amenities;
  final String description;

  /// «شروط الإيجار» (التأمين، العقد، الدفعات...).
  final List<ProjectStat> terms;
  final double? latitude;
  final double? longitude;
  final bool favorite;

  @override
  String? get imageUrl => images.isEmpty ? null : images.first;

  @override
  List<Object?> get props => [
    ...super.props,
    subtitle,
    address,
    postedAt,
    images,
    seller,
    tag,
    options,
    specsTitle,
    specs,
    amenities,
    description,
    terms,
    latitude,
    longitude,
    favorite,
  ];
}

/// فلتر RL02: الأقسام والمدد (أكتر من وحدة)، الدولة، المدينة، سقف السعر، والموثوقين.
class RentalsFilter extends Equatable {
  const RentalsFilter({
    this.categories = const {},
    this.durations = const {},
    this.country,
    this.city,
    this.maxPrice,
    this.verifiedOnly = false,
  });

  final Set<RentCategory> categories;
  final Set<RentDuration> durations;
  final Country? country;
  final String? city;
  final PriceCap? maxPrice;
  final bool verifiedOnly;

  int get activeCount => [
    categories.isNotEmpty,
    durations.isNotEmpty,
    country != null,
    city != null,
    maxPrice != null,
    verifiedOnly,
  ].where((on) => on).length;

  RentalsFilter copyWith({
    Set<RentCategory>? categories,
    Set<RentDuration>? durations,
    Country? Function()? country,
    String? Function()? city,
    PriceCap? Function()? maxPrice,
    bool? verifiedOnly,
  }) {
    return RentalsFilter(
      categories: categories ?? this.categories,
      durations: durations ?? this.durations,
      country: country != null ? country() : this.country,
      city: city != null ? city() : this.city,
      maxPrice: maxPrice != null ? maxPrice() : this.maxPrice,
      verifiedOnly: verifiedOnly ?? this.verifiedOnly,
    );
  }

  @override
  List<Object?> get props => [categories, durations, country, city, maxPrice, verifiedOnly];
}

class RentalsQuery extends Equatable {
  const RentalsQuery({
    required this.filter,
    this.search = '',
    this.sort = ProjectSort.newest,
    this.page = 1,
    this.perPage = 10,
  });

  final RentalsFilter filter;
  final String search;
  final ProjectSort sort;
  final int page;
  final int perPage;

  RentalsQuery copyWith({int? page, int? perPage}) => RentalsQuery(
    filter: filter,
    search: search,
    sort: sort,
    page: page ?? this.page,
    perPage: perPage ?? this.perPage,
  );

  @override
  List<Object?> get props => [filter, search, sort, page, perPage];
}
