import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/ads/data/models/business_ad_model.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';

abstract interface class BusinessAdsRemoteDataSource {
  Future<BusinessAdsPage> getMyBusinessAds(BusinessAdStatus status);

  Future<BusinessAd> setPaused(String id, {required bool paused});

  Future<void> delete(String id);

  Future<BusinessAd> submit(BusinessAdDraft draft);

  Future<void> saveDraft(BusinessAdDraft draft);
}

class BusinessAdsRemoteDataSourceImpl implements BusinessAdsRemoteDataSource {
  BusinessAdsRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<BusinessAdsPage> getMyBusinessAds(BusinessAdStatus status) async {
    final response = await _dio.get<Map<String, dynamic>>(
      ApiEndpoints.myBusinessAds,
      queryParameters: {'status': status.apiValue},
    );
    return BusinessAdModel.page(response.data ?? const {});
  }

  @override
  Future<BusinessAd> setPaused(String id, {required bool paused}) async {
    final response = await _dio.patch<Map<String, dynamic>>(ApiEndpoints.myBusinessAd(id), data: {'paused': paused});
    return BusinessAdModel.unwrap(response.data);
  }

  @override
  Future<void> delete(String id) => _dio.delete<void>(ApiEndpoints.myBusinessAd(id));

  @override
  Future<BusinessAd> submit(BusinessAdDraft draft) async {
    final response = await _dio.post<Map<String, dynamic>>(
      ApiEndpoints.myBusinessAds,
      data: await BusinessAdModel.toFormData(draft),
    );
    return BusinessAdModel.unwrap(response.data);
  }

  @override
  Future<void> saveDraft(BusinessAdDraft draft) async {
    await _dio.post<void>(ApiEndpoints.businessAdDrafts, data: await BusinessAdModel.toFormData(draft));
  }
}
