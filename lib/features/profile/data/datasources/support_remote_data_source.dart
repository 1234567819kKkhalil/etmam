import 'package:dio/dio.dart';
import 'package:etmam/core/network/api_endpoints.dart';
import 'package:etmam/features/profile/data/models/account_models.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';

abstract interface class SupportRemoteDataSource {
  Future<List<FaqItem>> getFaq();

  Future<SupportContact> getContact();

  Future<LegalDocument> getLegal(LegalDocumentType type);

  Future<List<MyReport>> getReports();

  Future<MyReportDetails> getReport(String id);

  Future<void> rateReply(String id, {required bool helpful});
}

class SupportRemoteDataSourceImpl implements SupportRemoteDataSource {
  SupportRemoteDataSourceImpl(this._dio);

  final Dio _dio;

  @override
  Future<List<FaqItem>> getFaq() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.faq);
    return AccountModels.list(response.data?['data'], AccountModels.faq);
  }

  @override
  Future<SupportContact> getContact() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.supportContact);
    return AccountModels.contact(AccountModels.data(response.data));
  }

  @override
  Future<LegalDocument> getLegal(LegalDocumentType type) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.legal(type.apiValue));
    return AccountModels.legal(type, AccountModels.data(response.data));
  }

  @override
  Future<List<MyReport>> getReports() async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.myReports);
    return AccountModels.list(response.data?['data'], AccountModels.report);
  }

  @override
  Future<MyReportDetails> getReport(String id) async {
    final response = await _dio.get<Map<String, dynamic>>(ApiEndpoints.myReport(id));
    return AccountModels.reportDetails(AccountModels.data(response.data));
  }

  @override
  Future<void> rateReply(String id, {required bool helpful}) =>
      _dio.post<void>(ApiEndpoints.rateReportReply(id), data: {'helpful': helpful});
}
