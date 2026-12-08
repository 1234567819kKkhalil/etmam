import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';

/// «إعلاناتي» (DL03–DL04) وإدارة الإعلان من تفاصيله (DL03-6 ← DL03-13).
abstract interface class MyAdsRepository {
  ResultFuture<MyAdsPage> getMyAds(MyAdsFilter filter);

  /// «علّم كمباع / كمؤجّر» ([closed] = true) أو الرجوع عنه.
  ResultFuture<MyAd> setClosed(String id, {required bool closed});

  /// «إيقاف مؤقت» ([paused] = true) أو «إعادة تفعيل الإعلان».
  ResultFuture<MyAd> setPaused(String id, {required bool paused});

  /// «أعد النشر» للمباع / المؤجّر (بيرجع للمراجعة).
  ResultFuture<MyAd> republish(String id);

  ResultFuture<void> delete(String id);
}
