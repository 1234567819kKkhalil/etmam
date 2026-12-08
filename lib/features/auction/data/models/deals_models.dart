import 'package:etmam/core/constants/countries.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';

/// تحويل ردود «صفقاتي» (snake_case) لـ entities.
abstract final class DealsModels {
  static Map<String, dynamic> _map(Object? value) => value is Map<String, dynamic> ? value : const {};

  static List<T> list<T>(Object? value, T Function(Map<String, dynamic>) parse) =>
      value is List ? value.whereType<Map<String, dynamic>>().map(parse).toList() : <T>[];

  static Country _country(Object? code) =>
      Country.values.firstWhere((country) => country.code == code, orElse: () => Country.saudi);

  static DateTime _date(Object? value) => DateTime.tryParse(value as String? ?? '')?.toLocal() ?? DateTime.now();

  static DealsSummary summary(Map<String, dynamic> json) => DealsSummary(
    myAds: json['my_ads'] as int? ?? 0,
    receivedBids: json['received_bids'] as int? ?? 0,
    myBids: json['my_bids'] as int? ?? 0,
  );

  static MyBid myBid(Map<String, dynamic> json) => MyBid(
    auctionId: json['auction_id'].toString(),
    title: json['title'] as String? ?? '',
    imageUrl: json['image'] as String?,
    country: _country(json['country']),
    myAmount: json['my_amount'] as num? ?? 0,
    highestAmount: json['highest_amount'] as num? ?? 0,
    endsAt: _date(json['ends_at']),
    status: MyBidStatus.fromApi(json['status'] as String?),
    sellerId: json['seller_id']?.toString(),
  );

  static DealListingInfo listing(Map<String, dynamic> json) => DealListingInfo(
    id: json['id'].toString(),
    title: json['title'] as String? ?? '',
    number: json['number'] as int? ?? 0,
    country: _country(json['country']),
    imageUrl: json['image'] as String?,
    categoryLabel: json['category_label'] as String? ?? '',
    location: json['location'] as String? ?? '',
  );

  static DealBid bid(Map<String, dynamic> json) => DealBid(
    id: json['id'].toString(),
    bidderName: json['bidder_name'] as String? ?? '',
    bidderId: json['bidder_id']?.toString(),
    amount: json['amount'] as num? ?? 0,
    placedAt: _date(json['placed_at']),
    isMine: json['is_mine'] as bool? ?? false,
  );

  static MyBidDetails myBidDetails(Map<String, dynamic> json) => MyBidDetails(
    listing: listing(_map(json['listing'])),
    status: MyBidStatus.fromApi(json['status'] as String?),
    endsAt: _date(json['ends_at']),
    myAmount: json['my_amount'] as num? ?? 0,
    highestAmount: json['highest_amount'] as num? ?? 0,
    openingPrice: json['opening_price'] as num? ?? 0,
    minIncrement: json['min_increment'] as num? ?? 0,
    history: list(json['history'], bid),
    sellerId: json['seller_id']?.toString(),
  );

  static MyAuction myAuction(Map<String, dynamic> json) => MyAuction(
    id: json['id'].toString(),
    title: json['title'] as String? ?? '',
    imageUrl: json['image'] as String?,
    country: _country(json['country']),
    endsAt: _date(json['ends_at']),
    openingPrice: json['opening_price'] as num? ?? 0,
    highestBid: json['highest_bid'] as num? ?? 0,
    bidsCount: json['bids_count'] as int? ?? 0,
    biddersCount: json['bidders_count'] as int? ?? 0,
    hasNewBid: json['has_new_bid'] as bool? ?? false,
    ended: json['ended'] as bool? ?? false,
    buyerName: json['buyer_name'] as String?,
    buyerId: json['buyer_id']?.toString(),
  );

  static AuctionBids auctionBids(Map<String, dynamic> json) => AuctionBids(
    listing: listing(_map(json['listing'])),
    auction: myAuction(_map(json['auction'])),
    bids: list(json['bids'], bid),
  );

  static AcceptedBid accepted(Map<String, dynamic> json) =>
      AcceptedBid(listing: listing(_map(json['listing'])), bid: bid(_map(json['bid'])));
}
