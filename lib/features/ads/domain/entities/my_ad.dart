import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// حالة إعلاني (DL03).
enum MyAdStatus {
  active('active'),
  paused('paused'),

  /// «قيد المراجعة» (الإدارة لسا ما وافقت).
  review('review'),

  /// «مباع ✓» (بيع) أو «تم التأجير ✓» (إيجار).
  closed('closed');

  MyAdStatus(this.apiValue);

  final String apiValue;

  static MyAdStatus fromApi(String? value) =>
      values.firstWhere((status) => status.apiValue == value, orElse: () => MyAdStatus.review);
}

/// فلتر «إعلاناتي»: الكل، نشط، موقف مؤقت، قيد المراجعة، مباع / تم التأجير.
enum MyAdsFilter {
  all,
  active,
  paused,
  review,
  closed;

  bool matches(MyAdStatus status) => switch (this) {
    MyAdsFilter.all => true,
    MyAdsFilter.active => status == MyAdStatus.active,
    MyAdsFilter.paused => status == MyAdStatus.paused,
    MyAdsFilter.review => status == MyAdStatus.review,
    MyAdsFilter.closed => status == MyAdStatus.closed,
  };
}

/// كرت إعلان بـ«إعلاناتي» (DL03).
class MyAd extends Equatable {
  const MyAd({
    required this.id,
    required this.kind,
    required this.title,
    required this.number,
    required this.country,
    required this.status,
    this.categoryLabel = '',
    this.price,
    this.priceUnit,
    this.imageUrl,
    this.views = 0,
    this.chats = 0,
    this.closedAt,
  });

  /// نفس رقم الإعلان بصفحة التفاصيل.
  final String id;

  /// بيع (ومنه السوم والخاص) أو إيجار: بيغيّر «علّم كمباع / كمؤجّر» ونص السعر.
  final ListingKind kind;
  final String title;
  final int number;
  final Country country;
  final MyAdStatus status;
  final String categoryLabel;
  final num? price;

  /// «ليلة» / «شهر» بالإيجار.
  final String? priceUnit;
  final String? imageUrl;
  final int views;
  final int chats;

  /// يوم البيع / التأجير.
  final DateTime? closedAt;

  bool get isRent => kind == ListingKind.rent;

  MyAd copyWith({MyAdStatus? status, DateTime? Function()? closedAt}) => MyAd(
    id: id,
    kind: kind,
    title: title,
    number: number,
    country: country,
    status: status ?? this.status,
    categoryLabel: categoryLabel,
    price: price,
    priceUnit: priceUnit,
    imageUrl: imageUrl,
    views: views,
    chats: chats,
    closedAt: closedAt == null ? this.closedAt : closedAt(),
  );

  @override
  List<Object?> get props => [
    id,
    kind,
    title,
    number,
    country,
    status,
    categoryLabel,
    price,
    priceUnit,
    imageUrl,
    views,
    chats,
    closedAt,
  ];
}

/// إعلاناتي مع عدد كل فلتر («الكل (6)»، «نشط (2)»...).
class MyAdsPage extends Equatable {
  const MyAdsPage({required this.items, this.counts = const {}});

  final List<MyAd> items;
  final Map<MyAdsFilter, int> counts;

  @override
  List<Object?> get props => [items, counts];
}
