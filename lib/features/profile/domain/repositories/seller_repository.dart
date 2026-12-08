import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';

abstract interface class SellerRepository {
  ResultFuture<SellerProfile> getSeller(String id);

  ResultFuture<Paginated<SellerListing>> getListings(SellerListingsQuery query);

  ResultFuture<Paginated<SellerReview>> getReviews(String sellerId, {int page = 1});

  ResultFuture<void> setFollowing(String sellerId, {required bool following});

  /// FO01 · البائعين اللي بتابعهم المستخدم (مع البحث والترتيب).
  ResultFuture<List<FollowedSeller>> getFollowing({FollowingSort sort = FollowingSort.newest, String query = ''});

  /// FO02 · «وقّف الإشعارات بس» بدون إلغاء المتابعة.
  ResultFuture<void> setFollowNotifications(String sellerId, {required bool enabled});

  ResultFuture<void> rate(RateSellerParams params);

  /// بترجع رقم البلاغ («R-20841») عشان يتابعه من «بلاغاتي».
  ResultFuture<String> report(ReportSellerParams params);
}
