import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/projects/data/models/project_models.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';

/// تحويل ردود السيرفر للسوم. التفاصيل = نفس ردّ المشروع + `auction`.
abstract final class AuctionModels {
  static AuctionListing listingFromJson(Map<String, dynamic> json) => AuctionListing(
    id: json['id'].toString(),
    number: (json['number'] as num?)?.toInt() ?? 0,
    title: json['title'] as String? ?? '',
    country: Country.fromCode(json['country'] as String?),
    category: ProjectCategory.fromApi(json['category'] as String?),
    city: json['city'] as String?,
    imageUrl: json['image'] as String?,
    price: json['current_bid'] as num? ?? json['price'] as num?,
    views: (json['views'] as num?)?.toInt() ?? 0,
    endsAt: _date(json['ends_at']),
  );

  static AuctionDetails detailsFromJson(Map<String, dynamic> json) => AuctionDetails(
    project: ProjectDetailsModel.fromJson(json),
    auction: infoFromJson(json['auction'] as Map<String, dynamic>? ?? const {}),
  );

  static AuctionInfo infoFromJson(Map<String, dynamic> json) => AuctionInfo(
    openingPrice: json['opening_price'] as num? ?? 0,
    minIncrement: json['min_increment'] as num? ?? 0,
    endsAt: _date(json['ends_at']),
    bidsCount: (json['bids_count'] as num?)?.toInt() ?? 0,
    biddersCount: (json['bidders_count'] as num?)?.toInt() ?? 0,
    bids: [
      for (final bid in (json['bids'] as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
        AuctionBid(
          bidderName: bid['bidder_name'] as String? ?? '',
          avatarUrl: bid['avatar'] as String?,
          amount: bid['amount'] as num? ?? 0,
          placedAt: _date(bid['placed_at']),
          isMine: bid['is_mine'] as bool? ?? false,
        ),
    ],
  );

  static DateTime _date(Object? value) => DateTime.tryParse(value as String? ?? '')?.toLocal() ?? DateTime.now();
}
