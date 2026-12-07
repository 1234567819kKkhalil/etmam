import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/auction/data/models/auction_models.dart';
import 'package:etmam/features/auction/domain/entities/auction.dart';
import 'package:etmam/features/projects/data/datasources/projects_remote_data_source.dart';
import 'package:etmam/features/projects/domain/entities/projects_query.dart';

abstract interface class AuctionsRemoteDataSource {
  Future<Paginated<AuctionListing>> getAuctions(ProjectsQuery query);

  Future<int> countAuctions(ProjectsFilter filter);

  Future<AuctionDetails> getAuction(String id);

  Future<AuctionInfo> placeBid(String id, {required num amount});

  Future<void> setFavorite(String id, {required bool favorite});

  Future<void> reportAuction(String id, {required String reason});
}

class AuctionsRemoteDataSourceImpl implements AuctionsRemoteDataSource {
  AuctionsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<Paginated<AuctionListing>> getAuctions(ProjectsQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.auctions,
      queryParameters: {
        ...ProjectsRemoteDataSourceImpl.filterParams(query.filter),
        'sort': query.sort.apiValue,
        'page': query.page,
        'per_page': query.perPage,
        if (query.search.trim().isNotEmpty) 'q': query.search.trim(),
      },
    );
    return Paginated.fromJson(response.data ?? const {}, AuctionModels.listingFromJson);
  }

  @override
  Future<int> countAuctions(ProjectsFilter filter) async {
    final page = await getAuctions(ProjectsQuery(filter: filter, perPage: 1));
    return page.total ?? page.items.length;
  }

  @override
  Future<AuctionDetails> getAuction(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.auctionDetails(id));
    return AuctionModels.detailsFromJson(_data(response.data));
  }

  @override
  Future<AuctionInfo> placeBid(String id, {required num amount}) async {
    final response = await _dio.post<Map<String, dynamic>>(ApiEndpoints.placeBid(id), data: {'amount': amount});
    return AuctionModels.infoFromJson(_data(response.data));
  }

  @override
  Future<void> setFavorite(String id, {required bool favorite}) async {
    final path = ApiEndpoints.auctionFavorite(id);
    await (favorite ? _dio.post<void>(path) : _dio.delete<void>(path));
  }

  @override
  Future<void> reportAuction(String id, {required String reason}) async {
    await _dio.post<void>(ApiEndpoints.auctionReport(id), data: {'reason': reason});
  }

  static Map<String, dynamic> _data(Map<String, dynamic>? body) {
    final data = body ?? const <String, dynamic>{};
    return data['data'] as Map<String, dynamic>? ?? data;
  }
}
