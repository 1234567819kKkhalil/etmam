import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/auction/data/datasources/auctions_remote_data_source.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/auction/domain/repositories/auctions_repository.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';

class AuctionsRepositoryImpl implements AuctionsRepository {
  AuctionsRepositoryImpl(this._remote);

  final AuctionsRemoteDataSource _remote;

  @override
  ResultFuture<Paginated<AuctionListing>> getAuctions(ProjectsQuery query) =>
      safeCall(() => _remote.getAuctions(query));

  @override
  ResultFuture<int> countAuctions(ProjectsFilter filter) => safeCall(() => _remote.countAuctions(filter));

  @override
  ResultFuture<AuctionDetails> getAuction(String id) => safeCall(() => _remote.getAuction(id));

  @override
  ResultFuture<AuctionInfo> placeBid(String id, {required num amount}) =>
      safeCall(() => _remote.placeBid(id, amount: amount));

  @override
  ResultFuture<void> setFavorite(String id, {required bool favorite}) =>
      safeCall(() => _remote.setFavorite(id, favorite: favorite));

  @override
  ResultFuture<void> reportAuction(String id, {required String reason}) =>
      safeCall(() => _remote.reportAuction(id, reason: reason));
}
