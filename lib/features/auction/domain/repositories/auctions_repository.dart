import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';

abstract interface class AuctionsRepository {
  ResultFuture<Paginated<AuctionListing>> getAuctions(ProjectsQuery query);

  /// «عرض 86 سوم» بشاشة الفلتر.
  ResultFuture<int> countAuctions(ProjectsFilter filter);

  ResultFuture<AuctionDetails> getAuction(String id);

  /// بيرجع السوم بعد ما انضاف سومك (السجل والعدّاد محدّثين).
  ResultFuture<AuctionInfo> placeBid(String id, {required num amount});

  ResultFuture<void> setFavorite(String id, {required bool favorite});

  ResultFuture<void> reportAuction(String id, {required String reason});
}
