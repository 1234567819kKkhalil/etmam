import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/profile/domain/entities/support.dart';

/// الدعم (ST10–ST12، ST18، ST19).
abstract interface class SupportRepository {
  ResultFuture<List<FaqItem>> getFaq();

  ResultFuture<SupportContact> getContact();

  ResultFuture<LegalDocument> getLegal(LegalDocumentType type);

  ResultFuture<List<MyReport>> getReports();

  ResultFuture<MyReportDetails> getReport(String id);

  /// «كان الرد مفيد؟».
  ResultFuture<void> rateReply(String id, {required bool helpful});
}
