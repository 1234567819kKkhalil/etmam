import 'package:etmam/core/error/error_handler.dart';
import 'package:etmam/features/ads/data/datasources/my_ads_remote_data_source.dart';
import 'package:etmam/features/ads/domain/entities/my_ad.dart';
import 'package:etmam/features/ads/domain/repositories/my_ads_repository.dart';

class MyAdsRepositoryImpl implements MyAdsRepository {
  MyAdsRepositoryImpl(this._remote);

  final MyAdsRemoteDataSource _remote;

  @override
  ResultFuture<MyAdsPage> getMyAds(MyAdsFilter filter) => safeCall(() => _remote.getMyAds(filter));

  @override
  ResultFuture<MyAd> setClosed(String id, {required bool closed}) =>
      safeCall(() => _remote.setClosed(id, closed: closed));

  @override
  ResultFuture<MyAd> setPaused(String id, {required bool paused}) =>
      safeCall(() => _remote.setPaused(id, paused: paused));

  @override
  ResultFuture<MyAd> republish(String id) => safeCall(() => _remote.republish(id));

  @override
  ResultFuture<void> delete(String id) => safeCall(() => _remote.delete(id));
}
