import 'package:equatable/equatable.dart';
import 'package:etmam/features/projects/domain/entities/project_details.dart';
import 'package:etmam/features/projects/domain/entities/sale_project.dart';

/// سوم واحد بـ «سجل السوم».
class AuctionBid extends Equatable {
  const AuctionBid({
    required this.bidderName,
    required this.amount,
    required this.placedAt,
    this.avatarUrl,
    this.isMine = false,
  });

  /// «أبو فهد» أو «مزايد 4,821» (السيرفر بيخفي الأسماء حسب إعدادات المزايد).
  final String bidderName;
  final String? avatarUrl;
  final num amount;
  final DateTime placedAt;
  final bool isMine;

  @override
  List<Object?> get props => [bidderName, avatarUrl, amount, placedAt, isMine];
}

/// كرت «تفاصيل السوم»: العدّاد، السوم الحالي، أقل زيادة، والسجل.
class AuctionInfo extends Equatable {
  const AuctionInfo({
    required this.openingPrice,
    required this.minIncrement,
    required this.endsAt,
    required this.bidsCount,
    required this.biddersCount,
    this.bids = const [],
  });

  final num openingPrice;

  /// «أقل زيادة مسموحة».
  final num minIncrement;
  final DateTime endsAt;
  final int bidsCount;
  final int biddersCount;

  /// الأحدث أول (أول وحدة = الأعلى).
  final List<AuctionBid> bids;

  /// السوم الحالي (الأعلى)، أو سعر الافتتاح إذا لسا ما حدا سام.
  num get currentBid => bids.isEmpty ? openingPrice : bids.first.amount;

  /// «أقل مبلغ تقدر تسومه».
  num get minNextBid => currentBid + minIncrement;

  /// «+126,000 ر.س» فوق سعر الافتتاح.
  num get increase => currentBid - openingPrice;

  bool isEnded(DateTime now) => !endsAt.isAfter(now);

  /// «ينتهي قريباً»: باقي أقل من 24 ساعة.
  bool isEndingSoon(DateTime now) => !isEnded(now) && endsAt.difference(now) < const Duration(hours: 24);

  @override
  List<Object?> get props => [openingPrice, minIncrement, endsAt, bidsCount, biddersCount, bids];
}

/// كرت بقائمة «السوم المباشر» (SM01). السعر = أعلى سوم.
class AuctionListing extends SaleProject {
  const AuctionListing({
    required super.id,
    required super.number,
    required super.title,
    required super.country,
    required super.category,
    required this.endsAt,
    super.imageUrl,
    super.price,
    super.views,
    super.city,
  });

  final DateTime endsAt;

  bool isEndingSoon(DateTime now) => endsAt.isAfter(now) && endsAt.difference(now) < const Duration(hours: 24);

  @override
  List<Object?> get props => [...super.props, endsAt];
}

/// SD01–SD31 · تفاصيل السوم = تفاصيل المشروع (نفس الكروت) + كرت السوم.
class AuctionDetails extends Equatable {
  const AuctionDetails({required this.project, required this.auction});

  final ProjectDetails project;
  final AuctionInfo auction;

  AuctionDetails withAuction(AuctionInfo auction) => AuctionDetails(project: project, auction: auction);

  @override
  List<Object?> get props => [project, auction];
}
