import 'package:etmam/features/home/domain/entities/listing.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// كرت إعلان ببروفايل البائع (SP01 / SP02). نوعه بيحدد شارة الزاوية
/// («بيع وتقبيل»، «سوم»، «إيجار»...) وصفحة التفاصيل اللي بيفتحها.
class SellerListing extends Listing {
  const SellerListing({
    required super.id,
    required super.number,
    required super.title,
    required super.kind,
    required super.country,
    required this.categoryLabel,
    super.imageUrl,
    super.price,
    super.rentPeriod,
    super.views,
  });

  /// القسم على الصورة («مطاعم»، «صالونات»، «شقق»). بييجي جاهز من السيرفر.
  final String categoryLabel;

  @override
  List<Object?> get props => [...super.props, categoryLabel];
}

/// ترتيب إعلانات البائع (SP02 «ترتيب: الأحدث ▾»).
enum SellerListingsSort {
  newest('newest'),
  priceLow('price_asc'),
  priceHigh('price_desc'),
  mostViewed('views');

  SellerListingsSort(this.apiValue);

  final String apiValue;
}

/// طلب صفحة من إعلانات البائع. [kind] null = الكل، و[ListingKind.sold] = تاب «تم البيع».
class SellerListingsQuery {
  const SellerListingsQuery({
    required this.sellerId,
    this.kind,
    this.sort = SellerListingsSort.newest,
    this.page = 1,
    this.perPage = 12,
  });

  final String sellerId;
  final ListingKind? kind;
  final SellerListingsSort sort;
  final int page;
  final int perPage;

  SellerListingsQuery next() =>
      SellerListingsQuery(sellerId: sellerId, kind: kind, sort: sort, page: page + 1, perPage: perPage);
}
