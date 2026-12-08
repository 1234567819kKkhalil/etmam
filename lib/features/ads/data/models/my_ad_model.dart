import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/home/domain/entities/listing_kind.dart';

/// تحويل إعلاناتي (snake_case) لـ [MyAd].
class MyAdModel extends MyAd {
  const MyAdModel({
    required super.id,
    required super.kind,
    required super.title,
    required super.number,
    required super.country,
    required super.status,
    super.categoryLabel,
    super.price,
    super.priceUnit,
    super.imageUrl,
    super.views,
    super.chats,
    super.closedAt,
  });

  factory MyAdModel.fromJson(Map<String, dynamic> json) => MyAdModel(
    id: json['id'].toString(),
    kind: ListingKind.fromApi(json['kind'] as String?),
    title: json['title'] as String? ?? '',
    number: json['number'] as int? ?? 0,
    country: Country.values.firstWhere((country) => country.code == json['country'], orElse: () => Country.saudi),
    status: MyAdStatus.fromApi(json['status'] as String?),
    categoryLabel: json['category_label'] as String? ?? '',
    price: json['price'] as num?,
    priceUnit: json['price_unit'] as String?,
    imageUrl: json['image'] as String?,
    views: json['views'] as int? ?? 0,
    chats: json['chats'] as int? ?? 0,
    closedAt: DateTime.tryParse(json['closed_at'] as String? ?? '')?.toLocal(),
  );

  static MyAdsPage page(Map<String, dynamic> json) {
    final items = json['data'];
    final counts = json['counts'];
    return MyAdsPage(
      items: items is List ? items.whereType<Map<String, dynamic>>().map(MyAdModel.fromJson).toList() : const [],
      counts: {
        if (counts is Map<String, dynamic>)
          for (final filter in MyAdsFilter.values)
            if (counts[filter.name] case final int count) filter: count,
      },
    );
  }
}
