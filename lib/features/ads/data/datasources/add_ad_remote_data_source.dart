import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/ads/data/models/ad_draft_model.dart';
import 'package:etmam/features/ads/data/models/ad_form_spec_model.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';

abstract interface class AddAdRemoteDataSource {
  Future<CategoryFormSpec> getCategorySpec(ProjectCategory category);

  Future<RentFormSpec> getRentSpec(RentPropertyType type);

  Future<SubmittedAd> submit(AdDraft draft);

  Future<void> saveDraft(AdDraft draft);
}

class AddAdRemoteDataSourceImpl implements AddAdRemoteDataSource {
  AddAdRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  Map<String, dynamic> _data(Response<Map<String, dynamic>> response) {
    final body = response.data ?? const <String, dynamic>{};
    final data = body['data'];
    return data is Map<String, dynamic> ? data : body;
  }

  @override
  Future<CategoryFormSpec> getCategorySpec(ProjectCategory category) async =>
      CategoryFormSpecModel.fromJson(
        _data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.adCategorySpec(category.apiValue))),
      );

  @override
  Future<RentFormSpec> getRentSpec(RentPropertyType type) async =>
      RentFormSpecModel.fromJson(_data(await _dio.get<Map<String, dynamic>>(ApiEndpoints.adRentSpec(type.apiValue))));

  @override
  Future<SubmittedAd> submit(AdDraft draft) async {
    final json = _data(
      await _dio.post<Map<String, dynamic>>(ApiEndpoints.myAds, data: await AdDraftModel.toFormData(draft)),
    );
    return SubmittedAd(id: json['id'].toString(), number: json['number'] as int? ?? 0);
  }

  @override
  Future<void> saveDraft(AdDraft draft) async {
    await _dio.post<void>(ApiEndpoints.adDrafts, data: await AdDraftModel.toFormData(draft));
  }
}
