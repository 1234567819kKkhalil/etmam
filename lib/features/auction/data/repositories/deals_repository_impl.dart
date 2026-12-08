import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/auction/data/datasources/deals_remote_data_source.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';
import 'package:etmam/features/auction/domain/repositories/deals_repository.dart';

class DealsRepositoryImpl implements DealsRepository {
  DealsRepositoryImpl(this._remote);

  final DealsRemoteDataSource _remote;

  @override
  ResultFuture<DealsSummary> getSummary() => safeCall(_remote.getSummary);

  @override
  ResultFuture<List<MyBid>> getMyBids(DealsPhase phase) => safeCall(() => _remote.getMyBids(phase));

  @override
  ResultFuture<MyBidDetails> getMyBidDetails(String auctionId) => safeCall(() => _remote.getMyBidDetails(auctionId));

  @override
  ResultFuture<List<MyAuction>> getMyAuctions(DealsPhase phase) => safeCall(() => _remote.getMyAuctions(phase));

  @override
  ResultFuture<AuctionBids> getAuctionBids(String auctionId) => safeCall(() => _remote.getAuctionBids(auctionId));

  @override
  ResultFuture<AcceptedBid> acceptBid(String auctionId, String bidId) =>
      safeCall(() => _remote.acceptBid(auctionId, bidId));

  @override
  ResultFuture<MyAuction> extendAuction(String auctionId, DateTime endsAt) =>
      safeCall(() => _remote.extendAuction(auctionId, endsAt));

  @override
  ResultFuture<void> endAuction(String auctionId) => safeCall(() => _remote.endAuction(auctionId));
}
