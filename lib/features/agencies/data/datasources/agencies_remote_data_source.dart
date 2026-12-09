import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/data/models/trade_models.dart';
import 'package:etmam/features/agencies/domain/entities/agency.dart';
import 'package:etmam/features/agencies/domain/entities/distributor.dart';
import 'package:etmam/features/agencies/domain/entities/trade_query.dart';
import 'package:etmam/features/agencies/domain/entities/wholesale_product.dart';

abstract interface class AgenciesRemoteDataSource {
  Future<Paginated<Agency>> getAgencies(TradeQuery query);

  Future<Agency> getAgency(String id);

  Future<Paginated<Distributor>> getDistributors(TradeQuery query);

  Future<Distributor> getDistributor(String id);

  Future<Paginated<WholesaleProduct>> getProducts(TradeQuery query);

  Future<WholesaleProduct> getProduct(String id);
}

class AgenciesRemoteDataSourceImpl implements AgenciesRemoteDataSource {
  AgenciesRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<Paginated<Agency>> getAgencies(TradeQuery query) => _page(ApiEndpoints.agencies, query, TradeModels.agency);

  @override
  Future<Agency> getAgency(String id) => _one(ApiEndpoints.agency(id), TradeModels.agency);

  @override
  Future<Paginated<Distributor>> getDistributors(TradeQuery query) =>
      _page(ApiEndpoints.distributors, query, TradeModels.distributor);

  @override
  Future<Distributor> getDistributor(String id) => _one(ApiEndpoints.distributor(id), TradeModels.distributor);

  @override
  Future<Paginated<WholesaleProduct>> getProducts(TradeQuery query) =>
      _page(ApiEndpoints.wholesaleProducts, query, TradeModels.product);

  @override
  Future<WholesaleProduct> getProduct(String id) => _one(ApiEndpoints.wholesaleProduct(id), TradeModels.product);

  Future<Paginated<T>> _page<T>(String path, TradeQuery query, T Function(Map<String, dynamic>) fromJson) async {
    final filter = query.filter;
    final response = await _dio.get<Map<String, dynamic>>(
      path,
      queryParameters: {
        'page': query.page,
        'per_page': query.perPage,
        'country': ?filter.country?.code,
        'city': ?filter.city,
        'category': ?filter.category?.apiValue,
        'type': ?filter.distributionType?.apiValue,
        if (query.search.trim().isNotEmpty) 'q': query.search.trim(),
      },
    );
    return Paginated.fromJson(response.data ?? const {}, fromJson);
  }

  Future<T> _one<T>(String path, T Function(Map<String, dynamic>) fromJson) async {
    final response = await _dio.get<Map<String, dynamic>>(path);
    return fromJson(TradeModels.unwrap(response.data));
  }
}
