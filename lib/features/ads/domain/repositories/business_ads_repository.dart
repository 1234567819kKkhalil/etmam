import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';

/// إعلانات الحساب التجاري: تاب «إعلانات الوكالة / الموزّع / المصنع» (DL00)،
/// إدارتها من التفاصيل (DL00-1)، وإضافتها (AD-AG / AD-DS / AD-PR / AD-FC).
abstract interface class BusinessAdsRepository {
  ResultFuture<BusinessAdsPage> getMyBusinessAds(BusinessAdStatus status);

  /// «توقيف» ([paused] = true) أو إعادة التفعيل من المفتاح.
  ResultFuture<BusinessAd> setPaused(String id, {required bool paused});

  ResultFuture<void> delete(String id);

  /// «متابعة للمراجعة»: بيرجع الإعلان وهو بانتظار المراجعة.
  ResultFuture<BusinessAd> submit(BusinessAdDraft draft);

  /// «حفظ كمسودة».
  ResultFuture<void> saveDraft(BusinessAdDraft draft);
}
