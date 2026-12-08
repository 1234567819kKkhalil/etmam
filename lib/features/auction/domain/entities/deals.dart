import 'package:equatable/equatable.dart';
import 'package:etmam/core/constants/countries.dart';

/// الأرقام الثلاثة فوق «صفقاتي»: إعلاناتي، طلبات وصلتني، مساوماتي.
class DealsSummary extends Equatable {
  const DealsSummary({this.myAds = 0, this.receivedBids = 0, this.myBids = 0});

  final int myAds;

  /// كل السومات اللي وصلت على مزاداتي.
  final int receivedBids;
  final int myBids;

  @override
  List<Object?> get props => [myAds, receivedBids, myBids];
}

/// «شغّالة / منتهية» بمساوماتي وطلبات المساومة.
enum DealsPhase {
  live('live'),
  ended('ended');

  DealsPhase(this.apiValue);

  final String apiValue;
}

/// حالة سومي على مشروع.
enum MyBidStatus {
  /// «تم تجاوز سومك» (برتقالي، زر «زد سومك»).
  outbid('outbid'),

  /// «أنت الأعلى».
  leading('leading'),

  /// «فزت بالسوم 🎉».
  won('won'),

  /// «رسى على مزايد ثاني».
  lost('lost');

  MyBidStatus(this.apiValue);

  final String apiValue;

  static MyBidStatus fromApi(String? value) =>
      values.firstWhere((status) => status.apiValue == value, orElse: () => MyBidStatus.leading);

  bool get isLive => this == outbid || this == leading;
}

/// DL01 / DL01B · كرت بـ«مساوماتي».
class MyBid extends Equatable {
  const MyBid({
    required this.auctionId,
    required this.title,
    required this.country,
    required this.myAmount,
    required this.highestAmount,
    required this.endsAt,
    required this.status,
    this.imageUrl,
    this.sellerId,
  });

  final String auctionId;
  final String title;
  final String? imageUrl;
  final Country country;
  final num myAmount;

  /// أعلى سوم (أو السعر النهائي إذا انتهى).
  final num highestAmount;
  final DateTime endsAt;
  final MyBidStatus status;

  /// للتواصل بعد الفوز.
  final String? sellerId;

  @override
  List<Object?> get props => [auctionId, title, imageUrl, country, myAmount, highestAmount, endsAt, status, sellerId];
}

/// سوم بالسجل (DL01-5 سجل سوماتي، DL02C السومات اللي وصلتك).
class DealBid extends Equatable {
  const DealBid({
    required this.id,
    required this.bidderName,
    required this.amount,
    required this.placedAt,
    this.bidderId,
    this.isMine = false,
  });

  final String id;
  final String bidderName;
  final String? bidderId;
  final num amount;
  final DateTime placedAt;
  final bool isMine;

  @override
  List<Object?> get props => [id, bidderName, bidderId, amount, placedAt, isMine];
}

/// الهيدر المشترك بصفحات السوم (DL01-5 و DL02C): الصورة، العنوان، والسطر تحته.
class DealListingInfo extends Equatable {
  const DealListingInfo({
    required this.id,
    required this.title,
    required this.number,
    required this.country,
    this.imageUrl,
    this.categoryLabel = '',
    this.location = '',
  });

  final String id;
  final String title;
  final int number;
  final Country country;
  final String? imageUrl;
  final String categoryLabel;

  /// «السعودية · الرياض».
  final String location;

  @override
  List<Object?> get props => [id, title, number, country, imageUrl, categoryLabel, location];
}

/// DL01-5 · تفاصيل سومي على مشروع.
class MyBidDetails extends Equatable {
  const MyBidDetails({
    required this.listing,
    required this.status,
    required this.endsAt,
    required this.myAmount,
    required this.highestAmount,
    required this.openingPrice,
    required this.minIncrement,
    this.history = const [],
    this.sellerId,
  });

  final DealListingInfo listing;
  final MyBidStatus status;
  final DateTime endsAt;
  final num myAmount;
  final num highestAmount;
  final num openingPrice;
  final num minIncrement;

  /// الأحدث أول: سومات المستخدم وسوم الأعلى منه.
  final List<DealBid> history;

  /// للتواصل بعد الفوز.
  final String? sellerId;

  /// «زد سومك · أقل مبلغ 457,500».
  num get minNextBid => highestAmount + minIncrement;

  @override
  List<Object?> get props => [
    listing,
    status,
    endsAt,
    myAmount,
    highestAmount,
    openingPrice,
    minIncrement,
    history,
    sellerId,
  ];
}

/// DL02 / DL02B · مزاد من مزاداتي بـ«طلبات المساومة».
class MyAuction extends Equatable {
  const MyAuction({
    required this.id,
    required this.title,
    required this.country,
    required this.endsAt,
    required this.openingPrice,
    required this.highestBid,
    required this.bidsCount,
    required this.biddersCount,
    this.imageUrl,
    this.hasNewBid = false,
    this.ended = false,
    this.buyerName,
    this.buyerId,
  });

  final String id;
  final String title;
  final String? imageUrl;
  final Country country;
  final DateTime endsAt;
  final num openingPrice;

  /// أعلى سوم، أو «السوم المقبول» إذا انتهى.
  final num highestBid;
  final int bidsCount;
  final int biddersCount;

  /// «سوم جديد» (البنفسجي) بدل «7 سومات».
  final bool hasNewBid;
  final bool ended;

  /// «المشتري» بعد قبول سوم.
  final String? buyerName;
  final String? buyerId;

  bool get sold => ended && buyerName != null;

  @override
  List<Object?> get props => [
    id,
    title,
    imageUrl,
    country,
    endsAt,
    openingPrice,
    highestBid,
    bidsCount,
    biddersCount,
    hasNewBid,
    ended,
    buyerName,
    buyerId,
  ];
}

/// DL02C · «شوف السومات»: المزاد مع كل السومات اللي وصلت عليه.
class AuctionBids extends Equatable {
  const AuctionBids({required this.listing, required this.auction, this.bids = const []});

  final DealListingInfo listing;
  final MyAuction auction;

  /// الأعلى أول.
  final List<DealBid> bids;

  DealBid? get top => bids.isEmpty ? null : bids.first;

  AuctionBids copyWith({MyAuction? auction}) =>
      AuctionBids(listing: listing, auction: auction ?? this.auction, bids: bids);

  @override
  List<Object?> get props => [listing, auction, bids];
}

/// DL02C-2 · «مبروك! قبلت السوم».
class AcceptedBid extends Equatable {
  const AcceptedBid({required this.listing, required this.bid});

  final DealListingInfo listing;
  final DealBid bid;

  @override
  List<Object?> get props => [listing, bid];
}
