import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/profile/data/datasources/seller_remote_data_source.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';
import 'package:etmam/features/profile/domain/repositories/seller_repository.dart';

class SellerRepositoryImpl implements SellerRepository {
  SellerRepositoryImpl(this._remote);

  final SellerRemoteDataSource _remote;

  @override
  ResultFuture<SellerProfile> getSeller(String id) => safeCall(() => _remote.getSeller(id));

  @override
  ResultFuture<Paginated<SellerListing>> getListings(SellerListingsQuery query) =>
      safeCall(() => _remote.getListings(query));

  @override
  ResultFuture<Paginated<SellerReview>> getReviews(String sellerId, {int page = 1}) =>
      safeCall(() => _remote.getReviews(sellerId, page: page));

  @override
  ResultFuture<void> setFollowing(String sellerId, {required bool following}) =>
      safeCall(() => _remote.setFollowing(sellerId, following: following));

  @override
  ResultFuture<List<FollowedSeller>> getFollowing({FollowingSort sort = FollowingSort.newest, String query = ''}) =>
      safeCall(() => _remote.getFollowing(sort: sort, query: query));

  @override
  ResultFuture<void> setFollowNotifications(String sellerId, {required bool enabled}) =>
      safeCall(() => _remote.setFollowNotifications(sellerId, enabled: enabled));

  @override
  ResultFuture<void> rate(RateSellerParams params) => safeCall(() => _remote.rate(params));

  @override
  ResultFuture<String> report(ReportSellerParams params) => safeCall(() => _remote.report(params));
}
