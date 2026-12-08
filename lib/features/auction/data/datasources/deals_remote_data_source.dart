import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/auction/data/models/deals_models.dart';
import 'package:etmam/features/auction/domain/entities/deals.dart';

abstract interface class DealsRemoteDataSource {
  Future<DealsSummary> getSummary();

  Future<List<MyBid>> getMyBids(DealsPhase phase);

  Future<MyBidDetails> getMyBidDetails(String auctionId);

  Future<List<MyAuction>> getMyAuctions(DealsPhase phase);

  Future<AuctionBids> getAuctionBids(String auctionId);

  Future<AcceptedBid> acceptBid(String auctionId, String bidId);

  Future<MyAuction> extendAuction(String auctionId, DateTime endsAt);

  Future<void> endAuction(String auctionId);
}

class DealsRemoteDataSourceImpl implements DealsRemoteDataSource {
  DealsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  Map<String, dynamic> _data(Response<Map<String, dynamic>> response) {
    final body = response.data ?? const <String, dynamic>{};
    final data = body['data'];
    return data is Map<String, dynamic> ? data : body;
  }

  Object? _list(Response<Map<String, dynamic>> response) => response.data?['data'];

  @override
  Future<DealsSummary> getSummary() async =>
      DealsModels.summary(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.dealsSummary)));

  @override
  Future<List<MyBid>> getMyBids(DealsPhase phase) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.myBids,
      queryParameters: {'phase': phase.apiValue},
    );
    return DealsModels.list(_list(response), DealsModels.myBid);
  }

  @override
  Future<MyBidDetails> getMyBidDetails(String auctionId) async =>
      DealsModels.myBidDetails(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.myBid(auctionId))));

  @override
  Future<List<MyAuction>> getMyAuctions(DealsPhase phase) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.myAuctions,
      queryParameters: {'phase': phase.apiValue},
    );
    return DealsModels.list(_list(response), DealsModels.myAuction);
  }

  @override
  Future<AuctionBids> getAuctionBids(String auctionId) async =>
      DealsModels.auctionBids(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.myAuctionBids(auctionId))));

  @override
  Future<AcceptedBid> acceptBid(String auctionId, String bidId) async => DealsModels.accepted(
    _data(await _dio.post<Map<String, dynamic>>(ApiEndpoints.acceptBid(auctionId), data: {'bid_id': bidId})),
  );

  @override
  Future<MyAuction> extendAuction(String auctionId, DateTime endsAt) async => DealsModels.myAuction(
    _data(
      await _dio.post<Map<String, dynamic>>(
        ApiEndpoints.extendAuction(auctionId),
        data: {'ends_at': endsAt.toUtc().toIso8601String()},
      ),
    ),
  );

  @override
  Future<void> endAuction(String auctionId) => _dio.post<void>(ApiEndpoints.endAuction(auctionId));
}
