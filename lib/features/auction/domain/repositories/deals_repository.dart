import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';

/// «صفقاتي» من جهة السوم: مساوماتي (أنا المزايد) وطلبات المساومة (أنا صاحب المزاد).
abstract interface class DealsRepository {
  ResultFuture<DealsSummary> getSummary();

  /// DL01 / DL01B.
  ResultFuture<List<MyBid>> getMyBids(DealsPhase phase);

  /// DL01-5.
  ResultFuture<MyBidDetails> getMyBidDetails(String auctionId);

  /// DL02 / DL02B.
  ResultFuture<List<MyAuction>> getMyAuctions(DealsPhase phase);

  /// DL02C.
  ResultFuture<AuctionBids> getAuctionBids(String auctionId);

  /// DL02C-1 ← DL02C-2: بينهي السوم فوراً لصالح [bidId].
  ResultFuture<AcceptedBid> acceptBid(String auctionId, String bidId);

  /// DL02C-3 ← DL02C-4: موعد انتهاء جديد.
  ResultFuture<MyAuction> extendAuction(String auctionId, DateTime endsAt);

  /// DL02C-5 ← DL02C-6: بيتسكّر بدون بيع.
  ResultFuture<void> endAuction(String auctionId);
}
