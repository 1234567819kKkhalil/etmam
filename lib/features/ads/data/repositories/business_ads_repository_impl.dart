import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/data/datasources/business_ads_remote_data_source.dart';
import 'package:etmam/features/ads/domain/entities/business_ad.dart';
import 'package:etmam/features/ads/domain/entities/business_ad_draft.dart';
import 'package:etmam/features/ads/domain/repositories/business_ads_repository.dart';

class BusinessAdsRepositoryImpl implements BusinessAdsRepository {
  BusinessAdsRepositoryImpl(this._remote);

  final BusinessAdsRemoteDataSource _remote;

  @override
  ResultFuture<BusinessAdsPage> getMyBusinessAds(BusinessAdStatus status) =>
      safeCall(() => _remote.getMyBusinessAds(status));

  @override
  ResultFuture<BusinessAd> setPaused(String id, {required bool paused}) =>
      safeCall(() => _remote.setPaused(id, paused: paused));

  @override
  ResultFuture<void> delete(String id) => safeCall(() => _remote.delete(id));

  @override
  ResultFuture<BusinessAd> submit(BusinessAdDraft draft) => safeCall(() => _remote.submit(draft));

  @override
  ResultFuture<void> saveDraft(BusinessAdDraft draft) => safeCall(() => _remote.saveDraft(draft));
}
