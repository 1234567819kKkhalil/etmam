import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/ads/data/models/my_ad_model.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';

abstract interface class MyAdsRemoteDataSource {
  Future<MyAdsPage> getMyAds(MyAdsFilter filter);

  Future<MyAd> setClosed(String id, {required bool closed});

  Future<MyAd> setPaused(String id, {required bool paused});

  Future<MyAd> republish(String id);

  Future<void> delete(String id);
}

class MyAdsRemoteDataSourceImpl implements MyAdsRemoteDataSource {
  MyAdsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  MyAd _ad(Response<Map<String, dynamic>> response) {
    final body = response.data ?? const <String, dynamic>{};
    final data = body['data'];
    return MyAdModel.fromJson(data is Map<String, dynamic> ? data : body);
  }

  @override
  Future<MyAdsPage> getMyAds(MyAdsFilter filter) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.myAds,
      queryParameters: {if (filter != MyAdsFilter.all) 'status': filter.name},
    );
    return MyAdModel.page(response.data ?? const {});
  }

  @override
  Future<MyAd> setClosed(String id, {required bool closed}) async =>
      _ad(await _dio.patch<Map<String, dynamic>>(ApiEndpoints.myAd(id), data: {'closed': closed}));

  @override
  Future<MyAd> setPaused(String id, {required bool paused}) async =>
      _ad(await _dio.patch<Map<String, dynamic>>(ApiEndpoints.myAd(id), data: {'paused': paused}));

  @override
  Future<MyAd> republish(String id) async => _ad(await _dio.post<Map<String, dynamic>>(ApiEndpoints.republishAd(id)));

  @override
  Future<void> delete(String id) => _dio.delete<void>(ApiEndpoints.myAd(id));
}
