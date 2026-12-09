import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/domain/entities/ad_draft.dart';
import 'package:etmam/features/ads/domain/entities/ad_form_spec.dart';
import 'package:etmam/features/projects/domain/entities/project_category.dart';

/// إضافة إعلان (AD01 ← AD-BS / AS / AP / AR).
abstract interface class AddAdRepository {
  /// خانات القسم وأمثلته (بيع وتقبيل، سوم، مشروع خاص).
  ResultFuture<CategoryFormSpec> getCategorySpec(ProjectCategory category);

  /// خانات نوع العقار وأمثلته (إيجار).
  ResultFuture<RentFormSpec> getRentSpec(RentPropertyType type);

  /// «متابعة للمراجعة»: الإعلان بيروح للإدارة.
  ResultFuture<SubmittedAd> submit(AdDraft draft);

  /// «حفظ كمسودة».
  ResultFuture<void> saveDraft(AdDraft draft);
}
