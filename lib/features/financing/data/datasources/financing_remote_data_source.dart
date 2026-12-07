import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/core/network/paginated.dart';
import 'package:etmam/features/financing/data/models/financier_model.dart';
import 'package:etmam/features/financing/domain/entities/financier.dart';
import 'package:etmam/features/financing/domain/entities/financiers_query.dart';

abstract interface class FinancingRemoteDataSource {
  Future<Paginated<Financier>> getFinanciers(FinanciersQuery query);

  Future<Financier> getFinancier(String id);
}

class FinancingRemoteDataSourceImpl implements FinancingRemoteDataSource {
  FinancingRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<Paginated<Financier>> getFinanciers(FinanciersQuery query) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.financiers,
      queryParameters: {
        'segment': query.segment.apiValue,
        'country': query.country.code,
        'page': query.page,
        'per_page': query.perPage,
        'city': ?query.city,
        if (query.search.trim().isNotEmpty) 'q': query.search.trim(),
      },
    );
    return Paginated.fromJson(response.data ?? const {}, FinancierModel.fromJson);
  }

  @override
  Future<Financier> getFinancier(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.financier(id));
    final data = response.data ?? const <String, dynamic>{};
    return FinancierModel.fromJson(data['data'] as Map<String, dynamic>? ?? data);
  }
}
