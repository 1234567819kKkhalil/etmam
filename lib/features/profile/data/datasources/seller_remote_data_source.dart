import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/profile/data/models/seller_models.dart';
import 'package:etmam/features/profile/domain/entities/followed_seller.dart';
import 'package:etmam/features/profile/domain/entities/seller_feedback.dart';
import 'package:etmam/features/profile/domain/entities/seller_listing.dart';
import 'package:etmam/features/profile/domain/entities/seller_profile.dart';

abstract interface class SellerRemoteDataSource {
  Future<SellerProfile> getSeller(String id);

  Future<Paginated<SellerListing>> getListings(SellerListingsQuery query);

  Future<Paginated<SellerReview>> getReviews(String sellerId, {int page = 1});

  Future<void> setFollowing(String sellerId, {required bool following});

  Future<List<FollowedSeller>> getFollowing({FollowingSort sort = FollowingSort.newest, String query = ''});

  Future<void> setFollowNotifications(String sellerId, {required bool enabled});

  Future<void> rate(RateSellerParams params);

  Future<String> report(ReportSellerParams params);
}

class SellerRemoteDataSourceImpl implements SellerRemoteDataSource {
  SellerRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<SellerProfile> getSeller(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.seller(id));
    final data = response.data ?? const <String, dynamic>{};
    return SellerModels.profile(data['data'] as Map<String, dynamic>? ?? data);
  }

  @override
  Future<Paginated<SellerListing>> getListings(SellerListingsQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.sellerListings(query.sellerId),
      queryParameters: {
        'kind': ?query.kind?.apiValue,
        'sort': query.sort.apiValue,
        'page': query.page,
        'per_page': query.perPage,
      },
    );
    return Paginated.fromJson(response.data ?? const {}, SellerModels.listing);
  }

  @override
  Future<Paginated<SellerReview>> getReviews(String sellerId, {int page = 1}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.sellerReviews(sellerId),
      queryParameters: {'page': page},
    );
    return Paginated.fromJson(response.data ?? const {}, SellerModels.review);
  }

  @override
  Future<void> setFollowing(String sellerId, {required bool following}) async {
    final path = ApiEndpoints.sellerFollow(sellerId);
    await (following ? _dio.post<void>(path) : _dio.delete<void>(path));
  }

  @override
  Future<List<FollowedSeller>> getFollowing({FollowingSort sort = FollowingSort.newest, String query = ''}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.myFollowing,
      queryParameters: {'sort': sort.apiValue, if (query.trim().isNotEmpty) 'q': query.trim()},
    );
    final data = response.data?['data'];
    return data is List ? data.whereType<Map<String, dynamic>>().map(SellerModels.followed).toList() : const [];
  }

  @override
  Future<void> setFollowNotifications(String sellerId, {required bool enabled}) =>
      _dio.patch<void>(ApiEndpoints.sellerFollow(sellerId), data: {'notify': enabled});

  @override
  Future<void> rate(RateSellerParams params) async {
    await _dio.post<void>(
      ApiEndpoints.sellerReviews(params.sellerId),
      data: {
        'stars': params.stars,
        'tags': params.tags.map((tag) => tag.apiValue).toList(),
        if (params.comment.trim().isNotEmpty) 'comment': params.comment.trim(),
        'deal_id': ?params.dealId,
      },
    );
  }

  @override
  Future<String> report(ReportSellerParams params) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.sellerReport(params.sellerId),
      data: {
        'reason': params.reason.apiValue,
        if (params.details.trim().isNotEmpty) 'details': params.details.trim(),
      },
    );
    final data = response.data ?? const <String, dynamic>{};
    return (data['reference'] ?? (data['data'] as Map<String, dynamic>?)?['reference'] ?? '').toString();
  }
}
