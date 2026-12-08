import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/profile/data/datasources/support_remote_data_source.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';
import 'package:etmam/features/profile/domain/repositories/support_repository.dart';

class SupportRepositoryImpl implements SupportRepository {
  SupportRepositoryImpl(this._remote);

  final SupportRemoteDataSource _remote;

  @override
  ResultFuture<List<FaqItem>> getFaq() => safeCall(_remote.getFaq);

  @override
  ResultFuture<SupportContact> getContact() => safeCall(_remote.getContact);

  @override
  ResultFuture<LegalDocument> getLegal(LegalDocumentType type) => safeCall(() => _remote.getLegal(type));

  @override
  ResultFuture<List<MyReport>> getReports() => safeCall(_remote.getReports);

  @override
  ResultFuture<MyReportDetails> getReport(String id) => safeCall(() => _remote.getReport(id));

  @override
  ResultFuture<void> rateReply(String id, {required bool helpful}) =>
      safeCall(() => _remote.rateReply(id, helpful: helpful));
}
