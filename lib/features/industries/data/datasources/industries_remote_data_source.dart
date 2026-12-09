import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/agencies/data/models/trade_models.dart';
import 'package:etmam/features/industries/data/models/saudi_factory_model.dart';
import 'package:etmam/features/industries/domain/entities/factories_query.dart';
import 'package:etmam/features/industries/domain/entities/saudi_factory.dart';

abstract interface class IndustriesRemoteDataSource {
  Future<Paginated<SaudiFactory>> getFactories(FactoriesQuery query);

  Future<SaudiFactory> getFactory(String id);
}

class IndustriesRemoteDataSourceImpl implements IndustriesRemoteDataSource {
  IndustriesRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<Paginated<SaudiFactory>> getFactories(FactoriesQuery query) async {
    final filter = query.filter;
    final search = query.search.trim();
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.saudiFactories,
      queryParameters: {
        'page': query.page,
        'per_page': query.perPage,
        'city': ?filter.city,
        'industry': ?filter.industry?.apiValue,
        if (search.isNotEmpty) 'q': search,
      },
    );
    return Paginated.fromJson(response.data ?? const {}, SaudiFactoryModel.fromJson);
  }

  @override
  Future<SaudiFactory> getFactory(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.saudiFactory(id));
    return SaudiFactoryModel.fromJson(TradeModels.unwrap(response.data));
  }
}
